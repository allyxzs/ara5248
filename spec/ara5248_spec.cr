require "spec"
require "../src/ara5248"

describe Ara5248 do
  it "identifies itself in three languages" do
    Ara5248.summary("en").should contain("ARA 5248")
    Ara5248.summary("pt").should contain("ARA 5248")
    Ara5248.summary("es").should contain("ARA 5248")
  end

  it "has ideas in EN, PT and ES" do
    Ara5248::IDEAS.size.should eq(4)
    Ara5248::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5248.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5248::Task.new("a", true), Ara5248::Task.new("b")]
    Ara5248.tasks_done(tasks).should eq(1)
    guests = [Ara5248::Guest.new("Ana", 1, true), Ara5248::Guest.new("Bob", 2)]
    Ara5248.confirmed_count(guests).should eq(1)
    Ara5248.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5248.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5248::Moment.new("20:00", "toast"), Ara5248::Moment.new("19:00", "arrival")]
    Ara5248.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5248.search_ideas("", "en").size.should eq(4)
    Ara5248.privacy_note("en").should contain("device")
    Ara5248.privacy_note("pt").should contain("aparelho")
    Ara5248.privacy_note("es").should contain("dispositivo")
  end
end
