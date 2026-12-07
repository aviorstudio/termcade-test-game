import termcade from "./.termcade-sdk";
import loon from "nicodes/loon@v0.1.0";
import emden from "nicodes/emden@v0.1.0";
import .game;
import os;

fn main() {
    var info = starter::info();
    info.id = "termcade-test-game";
    let status = termcade::local<starter::Game>(info, args()[1..],
        starter::create, starter::reset, starter::step, starter::draw, starter::result);
    if status != 0 { exit(status); }
}
