using AutoMapper;
using Bridge.Components.Labels;
using Bridge.Components.Orders;
using Bridge.Models.Static;

namespace Bridge.ViewModels
{
    public class LabelsViewModel : ViewModelBase
    {
        public LabelsViewModel(IMapper mapper) : base(mapper)
        { 

        }

        public string GetRouteName(string route) => LabelsStatic.RouteNameDict[route];

        public readonly Dictionary<string, Type> ComponentMap = new Dictionary<string, Type>
        {
            { LabelsStatic.Delivery.Parameter, typeof(Delivery) },
            { LabelsStatic.ClassOne.Parameter, typeof(ClassOne) },
            { LabelsStatic.ClassTwo.Parameter, typeof(ClassTwo) },
            { LabelsStatic.GeneralComments.Parameter, typeof(GeneralComments) }
        };
    }
}
