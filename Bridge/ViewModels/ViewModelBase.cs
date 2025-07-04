using AutoMapper;

namespace Bridge.ViewModels
{
    public class ViewModelBase
    {
        public Action? InvokeStateHasChanged { get; set; }

        protected IMapper mapper;

        public ViewModelBase(IMapper mapper) 
        {
            this.mapper = mapper;
        }
    }
}
