using AutoMapper;
using Bridge.Models;
using Bridge.Models.Scheduler;

namespace Bridge;

/// <summary>
/// Configures AutoMapper profiles for mapping between Insight models and API models.
/// </summary>
public class AutoMapping : Profile
{
    /// <summary>
    /// Initializes a new instance of the <see cref="AutoMapping"/> class.
    /// </summary>
    public AutoMapping()
    {
        CreateMap<ScheduleItem, ScheduleItem>();

        #region || -- FROM INSIGHT MODELS TO BRIDGE MODELS -------------------------- \\
        /*CreateMap<ScheduleItemDataRequest, ScheduleItem>();
        CreateMap<ScheduleItemDataResult, ScheduleItem>();*/
        #endregion

        #region || -- FROM BRIDGE MODELS TO INSIGHT MODELS -------------------------- \\
        /*CreateMap<ScheduleItem, ScheduleItemDataRequest>();
        CreateMap<ScheduleItem, ScheduleItemDataResult>();*/
        #endregion
    }
}
