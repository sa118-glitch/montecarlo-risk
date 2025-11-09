from flask import Flask, render_template, request
import matlab.engine

app = Flask(__name__)
eng = matlab.engine.start_matlab()

@app.route('/', methods=['GET', 'POST'])
def index():
    result = None
    if request.method == 'POST':
        numSim = int(request.form['numSim'])
        meanReturn = float(request.form['meanReturn'])
        stdReturn = float(request.form['stdReturn'])
        investment = float(request.form['investment'])

        risk = eng.montecarlo_sim(numSim, meanReturn, stdReturn, investment)
        result = f"{risk:.2f}"

    return render_template('index.html', result=result)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080, debug=True)
