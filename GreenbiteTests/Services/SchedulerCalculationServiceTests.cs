using Microsoft.VisualStudio.TestTools.UnitTesting;
using Bridge.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Exceptions;

namespace Bridge.Services.Tests
{
    [TestClass()]
    public partial class SchedulerCalculationServiceTests
    {
        BusinessDayHelperService businessDayHelperService = new();
        SchedulerCalculationService schedulerCalculationService;


        // Year 2001 chosen as 1st January is Monday
        public SchedulerCalculationServiceTests()
        {
            schedulerCalculationService = new(businessDayHelperService);
        }

        #region GetExpectedEndDateHour

        [TestMethod("Start hour 0 with duration 1"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDurationOne_ReturnsSameDatePlusDuration()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 1;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 1);
            float correctEndHour = 1;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Start hour 0 with duration 7"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDurationSeven_ReturnsSameDatePlusDuration()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 7;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 1);
            float correctEndHour = 7;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Start hour 0 with duration 10 exceeds 7.5 day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDurationTenExceedingDay_ReturnsNextDay()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 10;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 2);
            float correctEndHour = 2.5f;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Start hour 3 with duration 10 exceeds 7.5 day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenStartThreeDurationTenExceedingDay_ReturnsNextDay()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 3;
            float duration = 10;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 2);
            float correctEndHour = 5.5f;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Start hour 0 with duration 30 exceeds 7.5 day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDuration30ExceedingDay_ReturnsPlusThreeDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 30;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 4);
            float correctEndHour = 7.5f;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Start hour 0 with duration 33 exceeds 7.5 day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDuration33ExceedingDay_ReturnsPlusFourDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 33;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 5);
            float correctEndHour = 3;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Start hour 0 with duration 50 exceeds 7.5 day work hours and over 0 hour weekend"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDuration50ExceedingDay_ReturnsPlusEightDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 50;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 9);
            float correctEndHour = 5;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day - Start hour 0 with duration 1"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayDuration1_ReturnsSameDatePlusDuration()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 1;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 1);
            float correctEndHour = 1;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day - Start hour 0 with duration 7"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayDurationSeven_ReturnsNextDay()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 7;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 2);
            float correctEndHour = 3;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day - Start hour 3 with duration 7"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayStartThreeDurationSeven_ReturnsPlusTwoDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 3;
            float duration = 7;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 3);
            float correctEndHour = 2;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day - Start hour 0 with duration 30 over 0 hour weekend"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayDuration30_ReturnsPlus9Days()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 30;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 0, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 10);
            float correctEndHour = 2;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day, 2 hour weekends - Start hour 0 with duration 1"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayTwoHourWeekendsDuration1_ReturnsSameDatePlusDuration()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 1;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 2, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 1);
            float correctEndHour = 1;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day, 2 hour weekends - Start hour 0 with duration 7"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayTwoHourWeekendsDurationSeven_ReturnsNextDay()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 7;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 2, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 2);
            float correctEndHour = 3;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day, 2 hour weekends - Start hour 3 with duration 7"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayTwoHourWeekendsStartThreeDurationSeven_ReturnsPlusTwoDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 3;
            float duration = 7;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 2, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 3);
            float correctEndHour = 2;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day, 2 hour weekends - Start hour 0 with duration 30 over weekend"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayTwoHourWeekendsDuration30_ReturnsPlus8Days()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 30;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 2, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 9);
            float correctEndHour = 2;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("4 hour working day, 2 hour weekends - Start hour 0 with duration 23 over weekend"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenFourHourWorkDayTwoHourWeekendsDuration23_ReturnsPlus6Days()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 23;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 4, 2, startDate, null)
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 7);
            float correctEndHour = 1;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Descending work hours - Start hour 0 with duration 1"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDescWorkHoursDurationOne_ReturnsSameDatePlusDuration()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 1;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern()
                {
                    WorkPatternId = 1,
                    UserId = 1,
                    MondayHours = 6,
                    TuesdayHours = 5,
                    WednesdayHours = 4,
                    ThursdayHours = 3,
                    FridayHours = 2,
                    SaturdayHours = 1,
                    SundayHours = 0
                }
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 1);
            float correctEndHour = 1;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Descending work hours - Start hour 0 with duration 7"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDescWorkHoursDurationSeven_ReturnsNextDay()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 7;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern()
                {
                    WorkPatternId = 1,
                    UserId = 1,
                    MondayHours = 6,
                    TuesdayHours = 5,
                    WednesdayHours = 4,
                    ThursdayHours = 3,
                    FridayHours = 2,
                    SaturdayHours = 1,
                    SundayHours = 0
                }
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 2);
            float correctEndHour = 1;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Descending work hours - Start hour 0 with duration 10 exceeds day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDescWorkHoursDurationTenExceedingDay_ReturnsNextDay()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 10;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern()
                {
                    WorkPatternId = 1,
                    UserId = 1,
                    MondayHours = 6,
                    TuesdayHours = 5,
                    WednesdayHours = 4,
                    ThursdayHours = 3,
                    FridayHours = 2,
                    SaturdayHours = 1,
                    SundayHours = 0
                }
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 2);
            float correctEndHour = 4;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Descending work hours - Start hour 3 with duration 10 exceeds day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDescWorkHoursStartThreeDurationTenExceedingDay_ReturnsPlusTwoDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 3;
            float duration = 10;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern()
                {
                    WorkPatternId = 1,
                    UserId = 1,
                    MondayHours = 6,
                    TuesdayHours = 5,
                    WednesdayHours = 4,
                    ThursdayHours = 3,
                    FridayHours = 2,
                    SaturdayHours = 1,
                    SundayHours = 0
                }
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 3);
            float correctEndHour = 2;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Descending work hours - Start hour 0 with duration 30 exceeds day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDescWorkHoursDuration30ExceedingDay_ReturnsPlusEightDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 30;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern()
                {
                    WorkPatternId = 1,
                    UserId = 1,
                    MondayHours = 6,
                    TuesdayHours = 5,
                    WednesdayHours = 4,
                    ThursdayHours = 3,
                    FridayHours = 2,
                    SaturdayHours = 1,
                    SundayHours = 0
                }
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 9);
            float correctEndHour = 3;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Descending work hours - Start hour 0 with duration 42 exceeds day work hours"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDescWorkHoursDuration33ExceedingDay_ReturnsPlusFourDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 42;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern()
                {
                    WorkPatternId = 1,
                    UserId = 1,
                    MondayHours = 6,
                    TuesdayHours = 5,
                    WednesdayHours = 4,
                    ThursdayHours = 3,
                    FridayHours = 2,
                    SaturdayHours = 1,
                    SundayHours = 0
                }
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 13);
            float correctEndHour = 1;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        [TestMethod("Descending work hours - Start hour 0 with duration 50 exceeds 7.5 day work hours and over 0 hour weekend"), TestCategory("GetExpectedEndDateHour")]
        public void GetExpectedEndDateHour_GivenDescWorkHoursDuration50ExceedingDay_ReturnsPlusEightDays()
        {
            DateTime startDate = new DateTime(2001, 1, 1);
            float startHour = 0;
            float duration = 50;
            int employeeId = 1;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern()
                {
                    WorkPatternId = 1,
                    UserId = 1,
                    MondayHours = 6,
                    TuesdayHours = 5,
                    WednesdayHours = 4,
                    ThursdayHours = 3,
                    FridayHours = 2,
                    SaturdayHours = 1,
                    SundayHours = 0
                }
            };


            var expectedEndDateHour = schedulerCalculationService.GetExpectedEndDateHour(startDate, startHour, duration, employeeId, users, workPatterns);
            DateTime correctEndDate = new DateTime(2001, 1, 16);
            float correctEndHour = 2;


            Assert.AreEqual(correctEndDate, expectedEndDateHour.ExpectedEndDate);
            Assert.AreEqual(correctEndHour, expectedEndDateHour.ExpectedEndHour);
        }

        #endregion

        #region GetShuffledScheduleItems

        [TestMethod("Shuffle 1 item 1 hour"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_OneItemOneHour_ReturnsPlusOneHour()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject };
            float newStartHour = 0;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 2;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1, 
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 0, 
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 2,
                    Duration = 2
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 3,
                    Duration = 1
                }
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 1 locked item"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_GivenOneLockedItem_ThrowsException()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
                IsLocked = true
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject };
            float newStartHour = 0;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 2;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            bool errored = false;
            try
            {
                var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);
            }
            catch (ShuffleFailedException ex)
            {
                errored = true;
            }


            Assert.IsTrue(errored);
        }

        [TestMethod("Shuffle 4 items same day, all affected"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItems_ReturnsSameDayShuffledAll()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 2.5f;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 0.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 3,
                    Duration = 2.5f
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 3,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 4,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 4,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 5,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 5,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 5.5f,
                    Duration = 0.5f
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 5,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 5.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 6.5f,
                    Duration = 1
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 4 items same day, 3 affected"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItems_ReturnsSameDayShuffledThree()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 1.5f;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 0.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 2,
                    Duration = 1.5f
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 3,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 3,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 4,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 4,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 4.5f,
                    Duration = 0.5f
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 4 items same day, all affected, last locked"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItemsLastLocked_ThrowsException()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
                IsLocked = true
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 2.5f;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            bool errored = false;
            try
            {
                var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);
            }
            catch (ShuffleFailedException ex)
            {
                errored = true;
            }


            Assert.IsTrue(errored);
        }

        [TestMethod("Shuffle 4 items same day, all affected, third locked"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItemsThirdLocked_ThrowsException()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
                IsLocked = true
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 2.5f;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            bool errored = false;
            try
            {
                var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);
            }
            catch (ShuffleFailedException ex)
            {
                errored = true;
            }


            Assert.IsTrue(errored);
        }

        [TestMethod("Shuffle 4 items same day, 3 affected, last locked"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItemsLastLocked_ReturnsSameDayShuffledThree()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
                IsLocked = true
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 1.5f;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 0.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 2,
                    Duration = 1.5f
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 3,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 3,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 4,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 4,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 4.5f,
                    Duration = 0.5f
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 4 items same day, 3 affected, third locked"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItemsThreeAffectedThirdLocked_ThrowsException()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
                IsLocked = true
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 1.5f;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            bool errored = false;
            try
            {
                var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);
            }
            catch (ShuffleFailedException ex)
            {
                errored = true;
            }


            Assert.IsTrue(errored);
        }

        [TestMethod("Shuffle 4 items, all affected, exceeds day"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItemsExceedsDay_ReturnsNextDayShuffledAll()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 5.5f;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 0.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 6,
                    Duration = 5.5f
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 6,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 7,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 7,
                    ExpectedEndDate = new DateTime(2001, 1, 2),
                    ExpectedEndHour = 0.5f,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 2),
                    StartHour = 0.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 2),
                    ExpectedEndHour = 1,
                    Duration = 0.5f
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 5,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 2),
                    StartHour = 1,
                    ExpectedEndDate = new DateTime(2001, 1, 2),
                    ExpectedEndHour = 2,
                    Duration = 1
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 4 items, all affected, 2nd on edge of day"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItemsSecondEdgeOfDay_ReturnsNextDayShuffledAll()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 1,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 0.5f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 5;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 0.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 5.5f,
                    Duration = 5
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 5.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 6.5f,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 6.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 1),
                    ExpectedEndHour = 7.5f,
                    Duration = 1
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 2),
                    StartHour = 0,
                    ExpectedEndDate = new DateTime(2001, 1, 2),
                    ExpectedEndHour = 0.5f,
                    Duration = 0.5f
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 5,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 2),
                    StartHour = 0.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 2),
                    ExpectedEndHour = 1.5f,
                    Duration = 1
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 4 items different days, all affected, over 0 hour weekend"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FourItemsDifferentDaysOverZeroWeekend_ReturnsNextWeekShuffledAll()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 2),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 6,
                StartDate = new DateTime(2001, 1, 3),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 7,
                StartDate = new DateTime(2001, 1, 4),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 5),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4 };
            float newStartHour = 6f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 20;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 6f,
                    ExpectedEndDate = new DateTime(2001, 1, 4),
                    ExpectedEndHour = 3.5f,
                    Duration = 20
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 4),
                    StartHour = 3.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 5),
                    ExpectedEndHour = 1,
                    Duration = 5
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 5),
                    StartHour = 1,
                    ExpectedEndDate = new DateTime(2001, 1, 5),
                    ExpectedEndHour = 7,
                    Duration = 6
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 5),
                    StartHour = 7,
                    ExpectedEndDate = new DateTime(2001, 1, 8),
                    ExpectedEndHour = 6.5f,
                    Duration = 7
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 5,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 8),
                    StartHour = 6.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 9),
                    ExpectedEndHour = 3,
                    Duration = 4
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 5 items different days, last locked, 4 affected, over 0 hour weekend"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FiveItemsDifferentDaysLastLocked_ReturnsNextWeekShuffledFour()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 2),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 6,
                StartDate = new DateTime(2001, 1, 3),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 7,
                StartDate = new DateTime(2001, 1, 4),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 5),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            ScheduleItem shuffleSubject5 = new()
            {
                ScheduleItemId = 6,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 9),
                StartHour = 3,
                ExpectedEndDate = new DateTime(2001, 1, 9),
                ExpectedEndHour = 7,
                IsLocked = true
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4, shuffleSubject5 };
            float newStartHour = 6f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 20;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 6f,
                    ExpectedEndDate = new DateTime(2001, 1, 4),
                    ExpectedEndHour = 3.5f,
                    Duration = 20
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 4),
                    StartHour = 3.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 5),
                    ExpectedEndHour = 1,
                    Duration = 5
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 5),
                    StartHour = 1,
                    ExpectedEndDate = new DateTime(2001, 1, 5),
                    ExpectedEndHour = 7,
                    Duration = 6
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 5),
                    StartHour = 7,
                    ExpectedEndDate = new DateTime(2001, 1, 8),
                    ExpectedEndHour = 6.5f,
                    Duration = 7
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 5,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 8),
                    StartHour = 6.5f,
                    ExpectedEndDate = new DateTime(2001, 1, 9),
                    ExpectedEndHour = 3,
                    Duration = 4
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 5 items different days, 4th locked, over 0 hour weekend"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_FiveItemsDifferentDaysFourthLocked_ThrowsException()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 2),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 6,
                StartDate = new DateTime(2001, 1, 3),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 7,
                StartDate = new DateTime(2001, 1, 4),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 5),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
                IsLocked = true
            };
            ScheduleItem shuffleSubject5 = new()
            {
                ScheduleItemId = 6,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 9),
                StartHour = 3,
                ExpectedEndDate = new DateTime(2001, 1, 9),
                ExpectedEndHour = 7,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4, shuffleSubject5 };
            float newStartHour = 6f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 20;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
            };


            bool errored = false;
            try
            {
                var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler);
            }
            catch (ShuffleFailedException ex)
            {
                errored = true;
            }


            Assert.IsTrue(errored);
        }

        [TestMethod("Shuffle 5 items different days, check all, descending work pattern, 4 affected, over 0 hour weekend"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_CheckAllFiveItemsDifferentDaysDescWorkPattern_ReturnsNextWeekShuffledFour()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 2),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 6,
                StartDate = new DateTime(2001, 1, 3),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 7,
                StartDate = new DateTime(2001, 1, 4),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 5),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            ScheduleItem shuffleSubject5 = new()
            {
                ScheduleItemId = 6,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 9),
                StartHour = 3,
                ExpectedEndDate = new DateTime(2001, 1, 9),
                ExpectedEndHour = 7,
                IsLocked = true
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4, shuffleSubject5 };
            float newStartHour = 6f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 20;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
                {
                    MondayHours = 9,
                    TuesdayHours = 8,
                    WednesdayHours = 7,
                    ThursdayHours = 6,
                    FridayHours = 5,
                    SaturdayHours = 4,
                    SundayHours = 3
                }
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 6f,
                    ExpectedEndDate = new DateTime(2001, 1, 4),
                    ExpectedEndHour = 2,
                    Duration = 20
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 4),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 5),
                    ExpectedEndHour = 1,
                    Duration = 5
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 5),
                    StartHour = 1,
                    ExpectedEndDate = new DateTime(2001, 1, 6),
                    ExpectedEndHour = 2,
                    Duration = 6
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 6),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 8),
                    ExpectedEndHour = 2,
                    Duration = 7
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 5,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 8),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 8),
                    ExpectedEndHour = 6,
                    Duration = 4
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler, true);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 6 items different days, check all, descending work pattern, skip fifth, over 0 hour weekend"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_CheckAllSixItemsDifferentDaysDescWorkPattern_ReturnsNextWeekSkipFifth()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 2),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 2,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 6,
                StartDate = new DateTime(2001, 1, 3),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 3.5f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 7,
                StartDate = new DateTime(2001, 1, 4),
                StartHour = 3.5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 4,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 5),
                StartHour = 5f,
                ExpectedEndDate = new DateTime(2001, 1, 1),
                ExpectedEndHour = 6,
            };
            ScheduleItem shuffleSubject5 = new()
            {
                ScheduleItemId = 6,
                UserId = 1,
                EstimatedDuration = 3,
                StartDate = new DateTime(2001, 1, 9),
                StartHour = 3,
                ExpectedEndDate = new DateTime(2001, 1, 9),
                ExpectedEndHour = 6,
            };
            ScheduleItem shuffleSubject6 = new()
            {
                ScheduleItemId = 7,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 9),
                StartHour = 6,
                ExpectedEndDate = new DateTime(2001, 1, 10),
                ExpectedEndHour = 2.5f,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4, shuffleSubject5, shuffleSubject6 };
            float newStartHour = 6f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 20;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
                {
                    MondayHours = 9,
                    TuesdayHours = 8,
                    WednesdayHours = 7,
                    ThursdayHours = 6,
                    FridayHours = 5,
                    SaturdayHours = 4,
                    SundayHours = 3
                }
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 6f,
                    ExpectedEndDate = new DateTime(2001, 1, 4),
                    ExpectedEndHour = 2,
                    Duration = 20
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 4),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 5),
                    ExpectedEndHour = 1,
                    Duration = 5
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 3,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 5),
                    StartHour = 1,
                    ExpectedEndDate = new DateTime(2001, 1, 6),
                    ExpectedEndHour = 2,
                    Duration = 6
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 4,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 6),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 8),
                    ExpectedEndHour = 2,
                    Duration = 7
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 5,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 8),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 8),
                    ExpectedEndHour = 6,
                    Duration = 4
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 7,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 9),
                    StartHour = 6,
                    ExpectedEndDate = new DateTime(2001, 1, 10),
                    ExpectedEndHour = 2,
                    Duration = 4
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler, true);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                if (!correctShuffledItems[i].Equals(shuffledItems[i]))
                {
                    var hi = true;
                }
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 6 items different days, check all, ascending work pattern, affects first 2 and last, over 0 hour weekend"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_CheckAllSixItemsDifferentDaysAscWorkPattern_ReturnsNextWeekShuffledThree()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 2),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 2),
                ExpectedEndHour = 6,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 2,
                StartDate = new DateTime(2001, 1, 5),
                StartHour = 0f,
                ExpectedEndDate = new DateTime(2001, 1, 5),
                ExpectedEndHour = 2f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 6),
                StartHour = 2,
                ExpectedEndDate = new DateTime(2001, 1, 6),
                ExpectedEndHour = 7,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 7),
                StartHour = 1f,
                ExpectedEndDate = new DateTime(2001, 1, 7),
                ExpectedEndHour = 5,
            };
            ScheduleItem shuffleSubject5 = new()
            {
                ScheduleItemId = 6,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 9),
                StartHour = 0,
                ExpectedEndDate = new DateTime(2001, 1, 9),
                ExpectedEndHour = 0.5f,
            };
            ScheduleItem shuffleSubject6 = new()
            {
                ScheduleItemId = 7,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 10),
                StartHour = 2,
                ExpectedEndDate = new DateTime(2001, 1, 10),
                ExpectedEndHour = 6,
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4, shuffleSubject5, shuffleSubject6 };
            float newStartHour = 2f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 3;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
                {
                    MondayHours = 3,
                    TuesdayHours = 4,
                    WednesdayHours = 5,
                    ThursdayHours = 6,
                    FridayHours = 7,
                    SaturdayHours = 8,
                    SundayHours = 9
                }
            };


            var correctShuffledItems = new List<ShuffleResult>()
            {
                new ShuffleResult()
                {
                    ScheduleItemId = 1,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 1),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 2),
                    ExpectedEndHour = 2,
                    Duration = 3
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 2,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 2),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 3),
                    ExpectedEndHour = 3,
                    Duration = 5
                },
                new ShuffleResult()
                {
                    ScheduleItemId = 7,
                    UserId = 1,
                    StartDate = new DateTime(2001, 1, 10),
                    StartHour = 2,
                    ExpectedEndDate = new DateTime(2001, 1, 11),
                    ExpectedEndHour = 1,
                    Duration = 4
                },
            };
            var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler, true);


            Assert.AreEqual(correctShuffledItems.Count, shuffledItems.Count);
            for (int i = 0; i < shuffledItems.Count; i++)
            {
                Assert.IsTrue(correctShuffledItems[i].Equals(shuffledItems[i]));
            }
        }

        [TestMethod("Shuffle 6 items different days, check all, center not shuffled, last locked, affects first 2 and last, over 0 hour weekend"), TestCategory("GetShuffledScheduleItems")]
        public void GetShuffledScheduleItems_CheckAllSixItemsDifferentDaysCenterUnshuffledLastLocked_ThrowsException()
        {
            ScheduleItem shuffler = new()
            {
                ScheduleItemId = 1,
                UserId = 1,
                EstimatedDuration = 0.5f,
                StartDate = new DateTime(2001, 1, 1),
                StartHour = 0,
            };
            ScheduleItem shuffleSubject1 = new()
            {
                ScheduleItemId = 2,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 2),
                StartHour = 1,
                ExpectedEndDate = new DateTime(2001, 1, 2),
                ExpectedEndHour = 6,
            };
            ScheduleItem shuffleSubject2 = new()
            {
                ScheduleItemId = 3,
                UserId = 1,
                EstimatedDuration = 2,
                StartDate = new DateTime(2001, 1, 5),
                StartHour = 0f,
                ExpectedEndDate = new DateTime(2001, 1, 5),
                ExpectedEndHour = 2f,
            };
            ScheduleItem shuffleSubject3 = new()
            {
                ScheduleItemId = 4,
                UserId = 1,
                EstimatedDuration = 5,
                StartDate = new DateTime(2001, 1, 6),
                StartHour = 2,
                ExpectedEndDate = new DateTime(2001, 1, 6),
                ExpectedEndHour = 7,
            };
            ScheduleItem shuffleSubject4 = new()
            {
                ScheduleItemId = 5,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 7),
                StartHour = 1f,
                ExpectedEndDate = new DateTime(2001, 1, 7),
                ExpectedEndHour = 5,
            };
            ScheduleItem shuffleSubject5 = new()
            {
                ScheduleItemId = 6,
                UserId = 1,
                EstimatedDuration = 3f,
                StartDate = new DateTime(2001, 1, 9),
                StartHour = 2.5f,
                ExpectedEndDate = new DateTime(2001, 1, 10),
                ExpectedEndHour = 5.5f,
            };
            ScheduleItem shuffleSubject6 = new()
            {
                ScheduleItemId = 7,
                UserId = 1,
                EstimatedDuration = 4,
                StartDate = new DateTime(2001, 1, 10),
                StartHour = 0,
                ExpectedEndDate = new DateTime(2001, 1, 11),
                ExpectedEndHour = 4,
                IsLocked = true
            };
            List<ScheduleItem> futureScheduleItems = new List<ScheduleItem>() { shuffler, shuffleSubject1, shuffleSubject2, shuffleSubject3, shuffleSubject4, shuffleSubject5, shuffleSubject6 };
            float newStartHour = 2f;
            DateTime newStartDate = new DateTime(2001, 1, 1);
            float newDuration = 3;
            List<User> users = new List<User>()
            {
                new User() {UserId = 1}
            };
            List<WorkPattern> workPatterns = new List<WorkPattern>()
            {
                new WorkPattern(1, 1, 7.5f, 0, (DateTime)shuffler.StartDate, null)
                {
                    MondayHours = 3,
                    TuesdayHours = 4,
                    WednesdayHours = 5,
                    ThursdayHours = 6,
                    FridayHours = 7,
                    SaturdayHours = 8,
                    SundayHours = 9
                }
            };


            bool errored = false;
            try
            {
                var shuffledItems = schedulerCalculationService.GetShuffledScheduleItems(shuffler.ScheduleItemId, futureScheduleItems, newStartDate, newStartHour, newDuration, (int)shuffler.UserId, users, workPatterns, shuffler, true);
            }
            catch (ShuffleFailedException ex)
            {
                errored = true;
            }


            Assert.IsTrue(errored);
        }

        #endregion
    }
}