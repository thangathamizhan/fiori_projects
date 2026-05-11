const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {


   const { person } = this.entities


   this.before(['CREATE', 'UPDATE'], person, async (req) => {

      const { age } = req.data;

      if (age < 18) {
         req.data.criticality = '1'
      }
      else if (age > 18) {
         req.data.criticality = '3'
      }



      if (req.data.salary <= 0) {
         return req.error({
            code: '400',
            message: ' salary is invalid',
            target: 'salary'
         })
      }
   console.log("hi");
   
     console.log("image type",req.data.imageType);
     



   })

   //   this.on('READ',person,async(req)=>{



   //  return await SELECT.from(person).limit(2, 0);




   //   })






   this.on('increaseSalary', async (req) => {

      const { amount } = req.data;

      if (amount < 0) return req.error('amount must be greater than zero')

      const Id = req.params[0].Id;
      console.log('Id:', Id);


      await UPDATE(person).set({ salary: { xpr: ['salary', '+', amount] } }).where({ Id })


      req.info(`${amount} updated successfully`)


   })


   this.on('getTotalSalary', async (req) => {


      const result = await SELECT.one.from(person).columns('sum(salary) as totalSalary')


      req.info(`result.totalSalary ${result.totalSalary}`)
   })



   this.after('READ', person, async (data) => {

      data.forEach((item) => {

         if (item.projectCompletion < 3) {
            item.progressCritcality = 1
         }
         else if (item.projectCompletion >= 8) {
            item.progressCritcality = 3
         } else {
            item.progressCritcality = 2
         }


      })

   })

   this.after('CREATE',person,async(data,req)=>{

       
      req.notify(`successfully created`)


   })

})


