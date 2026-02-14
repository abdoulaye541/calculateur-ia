<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calculateur d'Automatisation Freelance IA</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Sora:wght@300;400;600;700&family=JetBrains+Mono:wght@400;600&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Sora', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
            color: white;
            min-height: 100vh;
            padding: 2rem;
            overflow-x: hidden;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            position: relative;
            z-index: 10;
        }
        
        /* Animations */
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }
        
        @keyframes pulse-slow {
            0%, 100% { opacity: 0.3; }
            50% { opacity: 0.6; }
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes glow {
            0%, 100% { box-shadow: 0 0 20px rgba(99, 102, 241, 0.3); }
            50% { box-shadow: 0 0 40px rgba(99, 102, 241, 0.6); }
        }
        
        .slide-up {
            animation: slideUp 0.8s ease-out forwards;
            opacity: 0;
        }
        
        .delay-1 { animation-delay: 0.1s; }
        .delay-2 { animation-delay: 0.2s; }
        .delay-3 { animation-delay: 0.3s; }
        .delay-4 { animation-delay: 0.4s; }
        
        /* Background effects */
        .bg-effect {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            animation: pulse-slow 4s ease-in-out infinite;
            pointer-events: none;
        }
        
        .bg-effect-1 {
            top: 10%;
            left: 10%;
            width: 300px;
            height: 300px;
            background: rgba(99, 102, 241, 0.15);
        }
        
        .bg-effect-2 {
            bottom: 10%;
            right: 10%;
            width: 400px;
            height: 400px;
            background: rgba(168, 85, 247, 0.15);
            animation-delay: 2s;
        }
        
        .bg-effect-3 {
            top: 50%;
            left: 40%;
            width: 350px;
            height: 350px;
            background: rgba(59, 130, 246, 0.15);
            animation-delay: 4s;
        }
        
        /* Header */
        .header {
            text-align: center;
            margin-bottom: 4rem;
        }
        
        .badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            background: rgba(99, 102, 241, 0.2);
            border: 1px solid rgba(99, 102, 241, 0.3);
            border-radius: 9999px;
            font-size: 0.875rem;
            color: #a5b4fc;
            margin-bottom: 1.5rem;
        }
        
        .badge svg {
            width: 16px;
            height: 16px;
        }
        
        h1 {
            font-size: clamp(2.5rem, 5vw, 4rem);
            font-weight: 700;
            line-height: 1.2;
            margin-bottom: 1.5rem;
        }
        
        .gradient-text {
            background: linear-gradient(90deg, #a78bfa 0%, #c084fc 50%, #f0abfc 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .subtitle {
            font-size: 1.25rem;
            color: #94a3b8;
            max-width: 600px;
            margin: 0 auto;
        }
        
        /* Cards */
        .card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 1.5rem;
            padding: 2rem;
            transition: all 0.3s ease;
        }
        
        .card:hover {
            background: rgba(255, 255, 255, 0.05);
            border-color: rgba(99, 102, 241, 0.4);
            transform: translateY(-4px);
        }
        
        .card-glow {
            animation: glow 3s ease-in-out infinite;
        }
        
        /* Controls */
        .controls-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }
        
        .control-group {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        
        .control-label {
            font-size: 0.875rem;
            color: #94a3b8;
            font-weight: 500;
        }
        
        .control-wrapper {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        
        .slider {
            flex: 1;
            -webkit-appearance: none;
            appearance: none;
            height: 8px;
            background: linear-gradient(90deg, #6366f1 0%, #8b5cf6 100%);
            border-radius: 10px;
            outline: none;
            cursor: pointer;
        }
        
        .slider::-webkit-slider-thumb {
            -webkit-appearance: none;
            appearance: none;
            width: 24px;
            height: 24px;
            background: white;
            border-radius: 50%;
            border: 4px solid #6366f1;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.5);
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .slider::-webkit-slider-thumb:hover {
            transform: scale(1.2);
            box-shadow: 0 6px 20px rgba(99, 102, 241, 0.7);
        }
        
        .slider::-moz-range-thumb {
            width: 24px;
            height: 24px;
            background: white;
            border-radius: 50%;
            border: 4px solid #6366f1;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.5);
            cursor: pointer;
            transition: all 0.2s;
        }
        
        .value-display {
            min-width: 80px;
            text-align: right;
        }
        
        .value-number {
            font-family: 'JetBrains Mono', monospace;
            font-size: 2rem;
            font-weight: 700;
            color: #a78bfa;
        }
        
        .value-unit {
            color: #64748b;
            font-size: 1rem;
        }
        
        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }
        
        .stat-card {
            padding: 1.5rem;
        }
        
        .stat-header {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 1rem;
        }
        
        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .stat-icon svg {
            width: 24px;
            height: 24px;
        }
        
        .icon-green {
            background: rgba(16, 185, 129, 0.2);
            color: #34d399;
        }
        
        .icon-purple {
            background: rgba(168, 85, 247, 0.2);
            color: #c084fc;
        }
        
        .icon-blue {
            background: rgba(59, 130, 246, 0.2);
            color: #60a5fa;
        }
        
        .stat-title {
            font-size: 1.125rem;
            color: #cbd5e1;
            font-weight: 600;
        }
        
        .stat-value {
            font-family: 'JetBrains Mono', monospace;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .stat-value-green { color: #34d399; }
        .stat-value-purple { color: #c084fc; }
        .stat-value-blue { color: #60a5fa; }
        
        .stat-description {
            font-size: 0.875rem;
            color: #64748b;
        }
        
        /* Charts Grid */
        .charts-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(450px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }
        
        @media (max-width: 768px) {
            .charts-grid {
                grid-template-columns: 1fr;
            }
        }
        
        .chart-title {
            font-size: 1.25rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
        }
        
        /* Bar Chart */
        .bar-chart {
            display: flex;
            gap: 3rem;
            align-items: flex-end;
            height: 250px;
            margin-bottom: 1rem;
        }
        
        .bar-group {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 1rem;
        }
        
        .bar {
            width: 100%;
            border-radius: 12px 12px 0 0;
            transition: all 0.5s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
        }
        
        .bar-red { background: #ef4444; }
        .bar-green { background: #10b981; }
        
        .bar-label {
            font-weight: 600;
            color: #cbd5e1;
        }
        
        .bar-value {
            position: absolute;
            top: -30px;
            left: 50%;
            transform: translateX(-50%);
            font-family: 'JetBrains Mono', monospace;
            font-weight: 700;
            font-size: 1.125rem;
            white-space: nowrap;
        }
        
        .chart-footer {
            text-align: center;
            color: #64748b;
            font-size: 0.875rem;
        }
        
        .chart-footer span {
            color: #34d399;
            font-weight: 700;
        }
        
        /* Pie Chart */
        .pie-chart-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 1.5rem;
        }
        
        .pie-chart {
            width: 200px;
            height: 200px;
            border-radius: 50%;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .pie-label {
            position: absolute;
            font-family: 'JetBrains Mono', monospace;
            font-size: 2.5rem;
            font-weight: 700;
            color: white;
            z-index: 10;
        }
        
        .pie-legend {
            display: flex;
            gap: 2rem;
            flex-wrap: wrap;
            justify-content: center;
        }
        
        .legend-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .legend-color {
            width: 16px;
            height: 16px;
            border-radius: 50%;
        }
        
        .legend-color-indigo { background: #6366f1; }
        .legend-color-gray { background: #e5e7eb; }
        
        .legend-text {
            font-size: 0.875rem;
            color: #94a3b8;
        }
        
        /* CTA */
        .cta-card {
            text-align: center;
            padding: 3rem 2rem;
        }
        
        .cta-title {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 1rem;
        }
        
        .cta-text {
            color: #94a3b8;
            margin-bottom: 2rem;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .cta-text span {
            color: #a78bfa;
            font-weight: 700;
        }
        
        .cta-button {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 1rem 2rem;
            background: linear-gradient(90deg, #6366f1 0%, #8b5cf6 100%);
            border: none;
            border-radius: 9999px;
            color: white;
            font-size: 1.125rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(99, 102, 241, 0.3);
        }
        
        .cta-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 40px rgba(99, 102, 241, 0.5);
        }
        
        .cta-button svg {
            width: 20px;
            height: 20px;
        }
        
        /* Section Header */
        .section-header {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 2rem;
        }
        
        .section-icon {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            background: rgba(99, 102, 241, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .section-icon svg {
            width: 20px;
            height: 20px;
            color: #a78bfa;
        }
        
        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
        }
    </style>
</head>
<body>
    <div class="bg-effect bg-effect-1"></div>
    <div class="bg-effect bg-effect-2"></div>
    <div class="bg-effect bg-effect-3"></div>
    
    <div class="container">
        <!-- Header -->
        <div class="header slide-up">
            <div class="badge">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"></polygon>
                </svg>
                Calculateur d'automatisation IA
            </div>
            <h1>
                Calculez votre<br>
                <span class="gradient-text">Liberté Financière</span>
            </h1>
            <p class="subtitle">
                Découvrez combien de temps et d'argent vous pouvez économiser en automatisant vos tâches de freelance
            </p>
        </div>

        <!-- Controls -->
        <div class="card card-glow slide-up delay-1">
            <div class="section-header">
                <div class="section-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"></polygon>
                    </svg>
                </div>
                <h2 class="section-title">Vos paramètres</h2>
            </div>
            
            <div class="controls-grid">
                <div class="control-group">
                    <label class="control-label">Tarif horaire (€)</label>
                    <div class="control-wrapper">
                        <input type="range" min="20" max="200" value="50" class="slider" id="hourlyRate">
                        <div class="value-display">
                            <span class="value-number" id="hourlyRateValue">50</span>
                            <span class="value-unit">€</span>
                        </div>
                    </div>
                </div>

                <div class="control-group">
                    <label class="control-label">Heures par semaine</label>
                    <div class="control-wrapper">
                        <input type="range" min="10" max="80" value="40" class="slider" id="hoursPerWeek">
                        <div class="value-display">
                            <span class="value-number" id="hoursPerWeekValue">40</span>
                            <span class="value-unit">h</span>
                        </div>
                    </div>
                </div>

                <div class="control-group">
                    <label class="control-label">Taux d'automatisation (%)</label>
                    <div class="control-wrapper">
                        <input type="range" min="0" max="100" value="80" class="slider" id="automationPercent">
                        <div class="value-display">
                            <span class="value-number" id="automationPercentValue">80</span>
                            <span class="value-unit">%</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Stats -->
        <div class="stats-grid slide-up delay-2">
            <div class="card stat-card">
                <div class="stat-header">
                    <div class="stat-icon icon-green">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="12" cy="12" r="10"></circle>
                            <polyline points="12 6 12 12 16 14"></polyline>
                        </svg>
                    </div>
                    <h3 class="stat-title">Temps libéré</h3>
                </div>
                <div class="stat-value stat-value-green">
                    <span id="hoursSaved">32.0</span>
                    <span style="font-size: 1.5rem; color: #64748b;">h/sem</span>
                </div>
                <p class="stat-description">Soit <span id="hoursYearly">1664</span> heures par an</p>
            </div>

            <div class="card stat-card">
                <div class="stat-header">
                    <div class="stat-icon icon-purple">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="1" x2="12" y2="23"></line>
                            <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                        </svg>
                    </div>
                    <h3 class="stat-title">Économies mensuelles</h3>
                </div>
                <div class="stat-value stat-value-purple">
                    <span id="moneySaved">6400</span>
                    <span style="font-size: 1.5rem; color: #64748b;">€</span>
                </div>
                <p class="stat-description">En valeur de temps économisé</p>
            </div>

            <div class="card stat-card">
                <div class="stat-header">
                    <div class="stat-icon icon-blue">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                            <polyline points="17 6 23 6 23 12"></polyline>
                        </svg>
                    </div>
                    <h3 class="stat-title">Potentiel annuel</h3>
                </div>
                <div class="stat-value stat-value-blue">
                    <span id="yearlyPotential">76800</span>
                    <span style="font-size: 1.5rem; color: #64748b;">€</span>
                </div>
                <p class="stat-description">Réinvestissez dans votre croissance</p>
            </div>
        </div>

        <!-- Charts -->
        <div class="charts-grid">
            <div class="card slide-up delay-2">
                <h3 class="chart-title">Avant vs Après l'automatisation</h3>
                <div class="bar-chart">
                    <div class="bar-group">
                        <div class="bar bar-red" id="barBefore" style="height: 100%;">
                            <div class="bar-value" id="barBeforeValue">40h</div>
                        </div>
                        <div class="bar-label">Avant IA</div>
                    </div>
                    <div class="bar-group">
                        <div class="bar bar-green" id="barAfter" style="height: 20%;">
                            <div class="bar-value" id="barAfterValue">8h</div>
                        </div>
                        <div class="bar-label">Après IA</div>
                    </div>
                </div>
                <p class="chart-footer">
                    Réduction de <span id="reductionText">32.0h</span> par semaine
                </p>
            </div>

            <div class="card slide-up delay-3">
                <h3 class="chart-title">Répartition des tâches</h3>
                <div class="pie-chart-container">
                    <div class="pie-chart" id="pieChart">
                        <div class="pie-label" id="pieLabel">80%</div>
                    </div>
                    <div class="pie-legend">
                        <div class="legend-item">
                            <div class="legend-color legend-color-indigo"></div>
                            <span class="legend-text">Automatisé (<span id="autoPercent">80</span>%)</span>
                        </div>
                        <div class="legend-item">
                            <div class="legend-color legend-color-gray"></div>
                            <span class="legend-text">Manuel (<span id="manualPercent">20</span>%)</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- CTA -->
        <div class="card cta-card slide-up delay-4">
            <h2 class="cta-title">Prêt à transformer votre activité ?</h2>
            <p class="cta-text">
                Avec <span id="ctaPercent">80</span>% d'automatisation, vous libérez <span id="ctaHours">32.0</span> heures par semaine.
                <br>
                C'est l'équivalent de <span id="ctaWeeks">41.6</span> semaines de travail par an !
            </p>
            <button class="cta-button">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"></polygon>
                </svg>
                Découvrir mes stratégies d'automatisation
            </button>
        </div>
    </div>

    <script>
        // Get all elements
        const hourlyRateSlider = document.getElementById('hourlyRate');
        const hoursPerWeekSlider = document.getElementById('hoursPerWeek');
        const automationPercentSlider = document.getElementById('automationPercent');
        
        const hourlyRateValue = document.getElementById('hourlyRateValue');
        const hoursPerWeekValue = document.getElementById('hoursPerWeekValue');
        const automationPercentValue = document.getElementById('automationPercentValue');
        
        // Update function
        function updateCalculations() {
            const hourlyRate = parseInt(hourlyRateSlider.value);
            const hoursPerWeek = parseInt(hoursPerWeekSlider.value);
            const automationPercent = parseInt(automationPercentSlider.value);
            
            // Update slider values
            hourlyRateValue.textContent = hourlyRate;
            hoursPerWeekValue.textContent = hoursPerWeek;
            automationPercentValue.textContent = automationPercent;
            
            // Calculate stats
            const hoursSavedPerWeek = (hoursPerWeek * automationPercent) / 100;
            const moneySaved = Math.round(hoursSavedPerWeek * hourlyRate * 4);
            const timeFreedYearly = Math.round(hoursSavedPerWeek * 52);
            const yearlyPotential = moneySaved * 12;
            const hoursAfter = hoursPerWeek - hoursSavedPerWeek;
            const weeksEquivalent = (timeFreedYearly / 40).toFixed(1);
            
            // Update stats
            document.getElementById('hoursSaved').textContent = hoursSavedPerWeek.toFixed(1);
            document.getElementById('hoursYearly').textContent = timeFreedYearly;
            document.getElementById('moneySaved').textContent = moneySaved.toLocaleString('fr-FR');
            document.getElementById('yearlyPotential').textContent = yearlyPotential.toLocaleString('fr-FR');
            
            // Update bar chart
            const maxHeight = 100;
            const beforeHeight = maxHeight;
            const afterHeight = (hoursAfter / hoursPerWeek) * maxHeight;
            
            document.getElementById('barBefore').style.height = beforeHeight + '%';
            document.getElementById('barAfter').style.height = afterHeight + '%';
            document.getElementById('barBeforeValue').textContent = hoursPerWeek + 'h';
            document.getElementById('barAfterValue').textContent = hoursAfter.toFixed(1) + 'h';
            document.getElementById('reductionText').textContent = hoursSavedPerWeek.toFixed(1) + 'h';
            
            // Update pie chart
            document.getElementById('pieLabel').textContent = automationPercent + '%';
            document.getElementById('autoPercent').textContent = automationPercent;
            document.getElementById('manualPercent').textContent = (100 - automationPercent);
            
            // Create pie chart gradient
            const pie = document.getElementById('pieChart');
            const manualPercent = 100 - automationPercent;
            pie.style.background = `conic-gradient(
                #6366f1 0% ${automationPercent}%,
                #e5e7eb ${automationPercent}% 100%
            )`;
            
            // Update CTA
            document.getElementById('ctaPercent').textContent = automationPercent;
            document.getElementById('ctaHours').textContent = hoursSavedPerWeek.toFixed(1);
            document.getElementById('ctaWeeks').textContent = weeksEquivalent;
        }
        
        // Add event listeners
        hourlyRateSlider.addEventListener('input', updateCalculations);
        hoursPerWeekSlider.addEventListener('input', updateCalculations);
        automationPercentSlider.addEventListener('input', updateCalculations);
        
        // Initial calculation
        updateCalculations();
    </script>
</body>
</html>
