// Domain Layer - Core Numerology Logic
class NumerologyCalculator {
  reduceToSingle(num) {
    if (num === 11 || num === 22 || num === 33) return num;

    while (num > 9) {
      num = num
        .toString()
        .split("")
        .reduce((sum, digit) => sum + parseInt(digit), 0);
    }
    return num;
  }

  getLetterValue(letter) {
    return letter.toUpperCase().charCodeAt(0) - 64;
  }

  isVowel(letter) {
    return ["A", "E", "I", "O", "U"].includes(letter.toUpperCase());
  }

  calculateLifePath(month, day, year) {
    const monthSum = this.reduceToSingle(month);
    const daySum = this.reduceToSingle(day);
    const yearSum = this.reduceToSingle(year);

    return this.reduceToSingle(monthSum + daySum + yearSum);
  }

  calculateDestiny(fullName) {
    const cleanName = fullName.replace(/[^A-Za-z]/g, "");

    const sum = cleanName.split("").reduce((total, letter) => {
      return total + this.getLetterValue(letter);
    }, 0);

    return this.reduceToSingle(sum);
  }

  calculateSoulUrge(fullName) {
    const cleanName = fullName.replace(/[^A-Za-z]/g, "");

    const sum = cleanName.split("").reduce((total, letter) => {
      if (this.isVowel(letter)) {
        return total + this.getLetterValue(letter);
      }
      return total;
    }, 0);

    return this.reduceToSingle(sum);
  }

  calculatePersonality(fullName) {
    const cleanName = fullName.replace(/[^A-Za-z]/g, "");

    const sum = cleanName.split("").reduce((total, letter) => {
      if (!this.isVowel(letter)) {
        return total + this.getLetterValue(letter);
      }
      return total;
    }, 0);

    return this.reduceToSingle(sum);
  }

  calculateMaturity(lifePath, destiny) {
    return this.reduceToSingle(lifePath + destiny);
  }

  calculateBalance(fullName) {
    const names = fullName.trim().split(/\s+/);
    const initials = names.map((name) => name[0]).join("");

    const sum = initials.split("").reduce((total, letter) => {
      return total + this.getLetterValue(letter);
    }, 0);

    return this.reduceToSingle(sum);
  }
}

// Use Case Layer
class CalculateNumerologyProfileUseCase {
  constructor(calculator) {
    this.calculator = calculator;
  }

  execute(person) {
    const lifePath = this.calculator.calculateLifePath(
      person.birthMonth,
      person.birthDay,
      person.birthYear,
    );

    const destiny = this.calculator.calculateDestiny(person.fullName);
    const soulUrge = this.calculator.calculateSoulUrge(person.fullName);
    const personality = this.calculator.calculatePersonality(person.fullName);
    const maturity = this.calculator.calculateMaturity(lifePath, destiny);
    const balance = this.calculator.calculateBalance(person.fullName);

    return {
      lifePath,
      destiny,
      soulUrge,
      personality,
      maturity,
      balance,
    };
  }
}

// Service Layer
class NumerologyService {
  constructor() {
    this.calculator = new NumerologyCalculator();
    this.useCase = new CalculateNumerologyProfileUseCase(this.calculator);
  }

  getProfile(person) {
    return this.useCase.execute(person);
  }

  getProfileForDate(date, name = "Unknown") {
    return this.getProfile({
      fullName: name,
      birthMonth: date.getMonth() + 1,
      birthDay: date.getDate(),
      birthYear: date.getFullYear(),
    });
  }
}

module.exports = {
  NumerologyCalculator,
  CalculateNumerologyProfileUseCase,
  NumerologyService,
};
