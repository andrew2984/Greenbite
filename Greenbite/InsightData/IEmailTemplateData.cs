using Bridge.Models.Logger;
using Bridge.Models.Scheduler;
using Bridge.Models;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IEmailTemplateData
    {
        #region Create

        [Sql("EmailTemplateModel_Create")]
        Task<EmailTemplateModel> CreateEmailTemplate(EmailTemplateModel emailTemplateModel);

        #endregion

        #region Read

        [Sql("EmailTemplateModel_Read_All")]
        [Recordset(1, typeof(EmailAttachment), IsChild = true, Id = "EmailTemplateModelId", GroupBy = "EmailTemplateModelId", Into = "Attachments")]
        Task<List<EmailTemplateModel>> GetAllEmailTemplates();

        #endregion

        #region Update

        [Sql("EmailTemplateModel_Update")]
        Task<EmailTemplateModel> UpdateEmailTemplate(EmailTemplateModel emailTemplateModel);

        #endregion

        #region Delete

        [Sql("EmailTemplateModel_Delete")]
        Task<EmailTemplateModel> DeleteEmailTemplate(int emailTemplateModelId);

        #endregion
    }
}
