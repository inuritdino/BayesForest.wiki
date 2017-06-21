function Scatter = fake_ssm(x)
% Fake SSM {B2,S1}-scatter generation. No tree structure produced.
% USAGE:
%   Scatter = fake_ssm(x)
% X - the input vector of parameters, dim: 6x1:
%   X(1) - number of samples for B2 scatter
%   X(2) - number of samples for S1 scatter
%   X(3) - mean of the normal distribution of B2 samples
%   X(4) - std of the normal distribution of B2 samples
%   X(5) - mean of the normal distribution of S1 samples
%   X(6) - std of the normal distribution of S1 samples
% Scatter - the fake scatter corresponding to one Branch and one Segment
% table.
%
% See also: rng, randn, rand

% Remeber the RNG state to restore it once the data is generated
s = rng;
% Remember the RNG state for sanity check at the end
state_before = s.State;

% Fix the RNG to some number (same in all fake_ssm invokations) to be
% consistent during the optimization.
rng(15);
% Generate the fake data
Scatter = {x(3) + x(4)*randn(5,x(1)), x(5) + x(6)*randn(4,x(2))};

% Restore the RNG state
rng(s);

% Get the RNG state again to check vs the state before the function call
s = rng;
state_after = s.State;

% The sanity check for the state
if(any(abs(state_before - state_after) > 1e-04))
    idx = find(state_before ~= state_after);
    disp(state_before(idx));
    disp(state_after(idx));
    disp('State is NOT OK');
end
end