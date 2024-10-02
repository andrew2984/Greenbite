using System.Reflection;

namespace Bridge.Services
{
    public class CloneService
    {
        //Returns clone of subject without _id field
        public T GetClone<T>(T subject)
        {
            Type subjectType = subject.GetType();
            T clone = (T)Activator.CreateInstance(subjectType);
            var properties = subjectType.GetProperties();

            SetProperties(subject, clone, properties);

            return clone;
        }

        //Returns object with properties set where it matches the subject
        public T GetMatchedObject<T>(object subject)
        {
            Type subjectType = subject.GetType();
            T clone = (T)Activator.CreateInstance(typeof(T));
            var properties = subjectType.GetProperties();

            SetProperties(subject, clone, properties);

            return clone;
        }

        private void SetProperties(object subject, object clone, PropertyInfo[] properties)
        {
            foreach (var property in properties)
            {
                if (property.Name == "_id") continue;

                var clonePropertyInfo = clone.GetType().GetProperty(property.Name);

                if (clonePropertyInfo != null)
                {
                    var subjectPropertyInfo = subject.GetType().GetProperty(property.Name);
                    var subjectValue = subjectPropertyInfo.GetValue(subject, null);

                    clonePropertyInfo.SetValue(clone, subjectValue);
                }
            }
        }
    }
}
