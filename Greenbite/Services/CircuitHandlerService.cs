using Bridge.Models;
using Microsoft.AspNetCore.Components.Server.Circuits;
using System.Collections.Concurrent;

namespace Bridge.Services
{
    public class CircuitHandlerService : CircuitHandler
    {
        public string CircuitId { get; set; }

        private IUserOnlineService _userOnlineService;
        private IAuthorisationService _authService;

        public CircuitHandlerService(IUserOnlineService userOnlineService, IAuthorisationService authorisationService)
        {
            _userOnlineService = userOnlineService;
            _authService = authorisationService;
        }

        public override async Task OnCircuitOpenedAsync(Circuit circuit, CancellationToken cancellationToken)
        {
            var user = await _authService.GetCurrentUser();
            _userOnlineService.Connect(circuit.Id, user);
            await base.OnCircuitOpenedAsync(circuit, cancellationToken);
        }

        public override async Task OnCircuitClosedAsync(Circuit circuit, CancellationToken cancellationToken)
        {
            _userOnlineService.Disconnect(CircuitId);
            await base.OnCircuitClosedAsync(circuit, cancellationToken);
        }

        public override async Task OnConnectionDownAsync(Circuit circuit, CancellationToken cancellationToken)
        {
            _userOnlineService.Disconnect(circuit.Id);
            await base.OnConnectionDownAsync(circuit, cancellationToken);
        }

        public override async Task OnConnectionUpAsync(Circuit circuit, CancellationToken cancellationToken)
        {
            var user = await _authService.GetCurrentUser();
            _userOnlineService.Connect(circuit.Id, user);
            await base.OnConnectionUpAsync(circuit, cancellationToken);
        }

    }
}
