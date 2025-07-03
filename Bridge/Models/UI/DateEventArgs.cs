namespace Bridge.Models.UI
{
    public class DateEventArgs : EventArgs
    {
        private readonly DateTime? dateTime;

        public DateEventArgs(DateTime? dateTime)
        {
            this.dateTime = dateTime;
        }

        public DateTime? DateTime
        {
            get { return dateTime; }
        }
    }
}
