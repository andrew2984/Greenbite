namespace Bridge.Models
{
    public class EmailInfo
    {
        public EmailTemplateModel EmailTemplateModel { get; set; }
        public List<string> Recipients { get; set; }
        public List<object> FieldSubstitutionContext { get; set; }
        public string Error { get; set; }
    }
}
