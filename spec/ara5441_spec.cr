require "spec"
require "../src/ara5441"

describe Ara5441 do
  it "identifies itself in three languages" do
    Ara5441.summary("en").should contain("ARA 5441")
    Ara5441.summary("pt").should contain("ARA 5441")
    Ara5441.summary("es").should contain("ARA 5441")
  end

  it "has ideas in EN, PT and ES" do
    Ara5441::IDEAS.size.should eq(4)
    Ara5441::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5441.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5441::Task.new("a", true), Ara5441::Task.new("b")]
    Ara5441.tasks_done(tasks).should eq(1)
    guests = [Ara5441::Guest.new("Ana", 1, true), Ara5441::Guest.new("Bob", 2)]
    Ara5441.confirmed_count(guests).should eq(1)
    Ara5441.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5441.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5441::Moment.new("20:00", "toast"), Ara5441::Moment.new("19:00", "arrival")]
    Ara5441.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5441.search_ideas("", "en").size.should eq(4)
    Ara5441.privacy_note("en").should contain("device")
    Ara5441.privacy_note("pt").should contain("aparelho")
    Ara5441.privacy_note("es").should contain("dispositivo")
  end
end
