function risk = montecarlo_sim(numSim, meanReturn, stdReturn, investment)
    % Monte Carlo simulation for portfolio risk
    returns = meanReturn + stdReturn .* randn(numSim, 1);
    portfolioValues = investment * (1 + returns);
    
    % Risk metric (Standard deviation of portfolio values)
    risk = std(portfolioValues);
    
    % --- Plot the distribution ---
    figure;
    histogram(portfolioValues, 50);
    title('Simulated Portfolio Value Distribution');
    xlabel('Portfolio Value');
    ylabel('Frequency');
    grid on;
    
    % Save the plot
    saveas(gcf, 'D:/montecarlo_project/static/portfolio_dist.png');
    close;
end
