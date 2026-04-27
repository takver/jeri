# A minor update
import random
from random import randint
from random import seed
from datetime import datetime
from time import sleep
now = datetime.now()
now = str(now)
timeseed = ""
for char in now:
    if char.isdigit():
        timeseed += char
timeseed = int(timeseed)
seed(timeseed)

print('\033c')




ca = "Ace of Clubs"
c2 = "Two of Clubs"
c3 = "Three of Clubs"
c4 = "Four of Clubs"
c5 = "Five of Clubs"
c6 = "Six of Clubs"
c7 = "Seven of Clubs"
c8 = "Eight of Clubs"
c9 = "Nine of Clubs"
c10 = 'Ten of Clubs'
cj = 'Jack of Clubs'
cq = 'Queen of Clubs'
ck = 'King of Clubs'

da = "Ace of Diamonds"
d2 = "Two of Diamonds"
d3 = "Three of Diamonds"
d4 = "Four of Diamonds"
d5 = "Five of Diamonds"
d6 = "Six of Diamonds"
d7 = "Seven of Diamonds"
d8 = "Eight of Diamonds"
d9 = "Nine of Diamonds"
d10 = 'Ten of Diamonds'
dj = 'Jack of Diamonds'
dq = 'Queen of Diamonds'
dk = 'King of Diamonds'

sa = "Ace of Spades"
s2 = "Two of Spades"
s3 = "Three of Spades"
s4 = "Four of Spades"
s5 = "Five of Spades"
s6 = "Six of Spades"
s7 = "Seven of Spades"
s8 = "Eight of Spades"
s9 = "Nine of Spades"
s10 = 'Ten of Spades'
sj = 'Jack of Spades'
sq = 'Queen of Spades'
sk = 'King of Spades'

ha = "Ace of Hearts"
h2 = "Two of Hearts"
h3 = "Three of Hearts"
h4 = "Four of Hearts"
h5 = "Five of Hearts"
h6 = "Six of Hearts"
h7 = "Seven of Hearts"
h8 = "Eight of Hearts"
h9 = "Nine of Hearts"
h10 = 'Ten of Hearts'
hj = 'Jack of Hearts'
hq = 'Queen of Hearts'
hk = 'King of Hearts'

cardlist = [ca, c2, c3, c4, c5, c6, c7, c8, c9, c10, cj, cq, ck, da, d2, d3, d4, d5, d6, d7, d8, d9, d10, dj, dq, dk, sa, s2, s3, s4, s5, s6, s7, s8, s9, s10, sj, sq, sk, ha, h2, h3, h4, h5, h6, h7, h8, h9, h10, hj, hq, hk]
carddict = {ca: 'AC', c2: '2C', c3: '3C', c4: '4C', c5: '5C', c6: '6C', c7: '7C', c8: '8C', c9: '9C', c10: '10C', cj: 'JC', cq: 'QC', ck: 'KC', da: 'AD', d2: '2D', d3: '3D', d4: '4D', d5: '5D', d6: '6D', d7: '7D', d8: '8D', d9: '9D', d10: '10D', dj: 'JD', dq: 'QD', dk: 'KD', sa: 'AS', s2: '2S', s3: '3S', s4: '4S', s5: '5S', s6: '6S', s7: '7S', s8: '8S', s9: '9S', s10: '10S', sj: 'JS', sq: 'QS', sk: 'KS', ha: 'AH', h2: '2H', h3: '3H', h4: '4H', h5: '5H', h6: '6H', h7: '7H', h8: '8H', h9: '9H', h10: '10H', hj: 'JH', hq: 'QH', hk: 'KH'}
dictcard = {v: k for k, v in carddict.items()}

Faces = ["Ace", "Jack", "Queen", "King"]
Special = ["Two of Clubs", "Ten of Diamonds"]




if False:
    card = '''
    _________________
    | |
    | Q |
    | /\ |
    | / \ |
    | \ / |
    | \/ |
    | Q |
    |_______________|

    '''

def shuffle(cards):
    assert type(cards) == list
    crds = cards.copy()
    random.shuffle(crds)
    return crds

#print(shuffle(cardlist))

class Player():
    def __init__(self, name, hand, score, pile):
        self.name = name
        if self.name == "you":
            self.genitive = "your"
        elif self.name == 'I':
            self.genitive = "my"
        else:
            self.genitive = self.name+"'s"
        self.hand = hand
        self.score = score
        self.pile = pile


deck = shuffle(cardlist)

player = Player('you', [], 0, [])
Gerald = Player("I", [], 0, [])

hands = [player.hand, Gerald.hand]

downcards = []

def deal(hands, deck, todeal=5):
    dealt = 0

    while (len(deck) >= len(hands)) and dealt < todeal:
        for hand in hands:
            hand.append(deck[0])
            deck.pop(0)
        dealt += 1

def turntop(deck, downcards):
    downcards.append(deck.pop(0))

turntop(deck, downcards)
deal(hands, deck)

for hand in hands:
    #print(hand, '\n\n\n')
    pass

def cardnumber(card):
    cardsplit = card.split(" ")
    return cardsplit[0]

def play(hand, card, downcards):
    assert card in hand
    hand.remove(card)
    downcards.append(card)


def autoplay(hand, downcards):
    try:
        topcard = downcards[-1]
        tcn = cardnumber(topcard)
    except:
        topcard = None
        tcn = None

    for card in hand:
        if cardnumber(card) == tcn:
            play(hand, card, downcards)
            return card
    while True:
        card = random.choice(hand)
        if cardnumber(card) == 'Jack' and len(hand) > 1:
            continue
        elif cardnumber(card) in Faces or card in Special:
            nonspecial = []
            jackinhand = False
            badmove = randint(1, 10)
            if badmove > 1:
                badmove = 0
            for cd in hand:
                if cd not in Special and cardnumber(cd) not in Faces:
                    nonspecial.append(cd)
                elif cardnumber(cd) == "Jack":
                    jackinhand = True
            if len(nonspecial) and not jackinhand and not badmove:
                card = random.choice(nonspecial)

            play(hand, card, downcards)
            return card

        else:
            play(hand, card, downcards)
            return card

def check(downcards, plyr):
    #print('DEBUG downcards:', downcards)
    try:
        topcard = downcards[-1]
        tcn = cardnumber(topcard)
    except:
        topcard = None
        tcn = None
    try:
        seccard = downcards[-2]
        scn = cardnumber(seccard)
    except:
        seccard = None
        scn = None
    #print("DEBUG tcn:", tcn)
    #print("DEBUG scn:", scn)
    if (tcn == scn or tcn == "Jack") and tcn and scn:
        if len(downcards) == 2 and tcn == scn:
            plyr.score += 10
        if cardnumber(downcards[-2]) == "Jack":
            plyr.score += 10

        for i in range(len(downcards)):
            c = downcards.pop()
            plyr.pile.append(c)
            if cardnumber(c) in Faces or c in Special:
                plyr.score += 1
        print('{} sweep up the cards!\n{} new score: {}!'.format(plyr.name.capitalize(), plyr.genitive, str(plyr.score)))
        sleep(1.2)
        try:
            assert downcards == []
        except:
            quit(str(downcards) + str(plyr.pile))


def xeri():
    global downcards
    global deck

    gofirst = randint(0, 1)
    if gofirst:
        input("Well, you go first. Ready to begin?")
    else:
        input("Ahah! I shall go first. Ready?")

    while len(deck) > 1:
        print('\033c')
        while len(player.hand) > 0:
            print("\033cYour Hand:")

            for card in player.hand:
                print(carddict[card] + " : "+card)

            print('\n')
            print('Your score: {}; my score: {}.'.format(player.score, Gerald.score))

            if len(downcards):
                print('Top Card: ', downcards[-1], '\n')
            else:
                print("No cards are down!")

            while True and gofirst:
                i = input('Which card would you like to play? ').capitalize().replace('diamonds', 'Diamonds').replace("hearts", 'Hearts').replace("spades", 'Spades').replace('clubs', 'Clubs')
                if i.upper() in carddict.values():
                    i = dictcard[i.upper()]
                try:
                    play(player.hand, i, downcards)
                    break
                except:
                    print('You don\'t have that card ({})!'.format(i))
            check(downcards, player)

            if len(Gerald.hand):
                gplayed = autoplay(Gerald.hand, downcards)
                gofirst = 1
                print("\nI play a {}.\n".format(gplayed))
                check(downcards, Gerald)
            else:
                gofirst = 0

            input('\n\n\nContinue...')

        deal(hands, deck)

    if len(player.pile) > len(Gerald.pile):
        player.score += 3
        print("You have the most cards! You gain 3 bonus points!")
    elif len(Gerald.pile) > len(player.pile):
        Gerald.score += 3
        print("I have the most cards! I gain 3 bonus points!")
    else:
        player.score += 1
        Gerald.score += 1
        print("We both have the same number of cards... we each gain 1 bonus point!")

    print("Final Scores:\n{}: {}\n{}: {}".format(player.name, player.score, Gerald.name, Gerald.score))

    if player.score > Gerald.score:
        print("Drat. You win. Good game, I guess...")
    elif Gerald.score > player.score:
        print("Yay! I win!")
    else:
        print("Good game! It's a tie!")

try:
    xeri()
except KeyboardInterrupt:
    quit("\n\nYou concede the match. I win!")
