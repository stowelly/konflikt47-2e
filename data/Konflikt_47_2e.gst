<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<gameSystem id="79af-78f5-85b2-5ede" name="Konflikt '47 (2nd Edition)" revision="1" battleScribeVersion="2.03" authorName="Community" xmlns="http://www.battlescribe.net/schema/gameSystemSchema">
  <readme>Generated from Warlord Games army lists, November 2026. Weapon statistics and Platoon (Force Selection) rules are in the Konflikt '47 rulebook and are not included.</readme>
  <publications>
    <publication id="0e23-6873-b2f3-b34d" name="Warlord Games army lists, November 2026"/>
    <publication id="43a6-4c2e-2216-675b" name="Konflikt '47 Rulebook (2025)"/>
  </publications>
  <costTypes>
    <costType id="04d6-9444-c218-8681" name="pts" defaultCostLimit="-1" hidden="false"/>
  </costTypes>
  <profileTypes>
    <profileType id="8ecf-8a8f-f881-aeb3" name="Unit">
      <characteristicTypes>
        <characteristicType id="bb8a-4727-8a56-0ce7" name="Unit Type"/>
        <characteristicType id="ca08-7b6b-5357-c32f" name="Composition"/>
        <characteristicType id="ffd2-f2ca-f47a-6e1c" name="Base Size"/>
        <characteristicType id="c497-588f-fa7e-a997" name="Standard Weapons"/>
        <characteristicType id="f791-84c4-be1d-df26" name="Movement"/>
        <characteristicType id="7cd2-ec54-e92c-8c55" name="Damage Value"/>
        <characteristicType id="86f0-2499-f029-612d" name="Morale Value"/>
        <characteristicType id="6557-c4b8-d8bf-1d7d" name="Transport"/>
        <characteristicType id="27d4-8b9e-09b4-97ac" name="Tow"/>
      </characteristicTypes>
    </profileType>
    <profileType id="c990-fb9e-f68d-7510" name="Hero Statistics">
      <characteristicTypes>
        <characteristicType id="f025-0039-363a-37ba" name="Guts"/>
        <characteristicType id="c4f3-73fa-39b7-0312" name="Rift Mastery"/>
        <characteristicType id="6b5e-3e3d-d3cb-6195" name="Luck"/>
      </characteristicTypes>
    </profileType>
    <profileType id="5307-7b1b-64b7-e299" name="Rift Unit">
      <characteristicTypes>
        <characteristicType id="fb1c-f6cb-4a34-e1bf" name="Condition"/>
        <characteristicType id="92ce-0c81-5844-4ab9" name="Rift Dice"/>
        <characteristicType id="1875-9bde-a889-e676" name="Active Rift Enhancement"/>
        <characteristicType id="4cc1-ff1b-c1f7-1d8c" name="Surging Bonus"/>
        <characteristicType id="f6be-b3fb-25da-b694" name="Exhausted Penalty"/>
        <characteristicType id="4104-1780-eab6-2afe" name="Notes"/>
      </characteristicTypes>
    </profileType>
    <profileType id="5182-ad03-a642-e639" name="Weapon">
      <characteristicTypes>
        <characteristicType id="c603-cda3-fb20-d6b7" name="Range"/>
        <characteristicType id="94ac-f019-a547-1544" name="Shots"/>
        <characteristicType id="1020-3de2-80be-aa6f" name="Pen"/>
        <characteristicType id="108a-d95b-bfc8-077c" name="Special Rules"/>
      </characteristicTypes>
    </profileType>
  </profileTypes>
  <categoryEntries>
    <categoryEntry id="9742-c8cb-be5c-c609" name="Heroes" hidden="false"/>
    <categoryEntry id="2766-5792-6715-87ac" name="Headquarters" hidden="false"/>
    <categoryEntry id="f3a3-2277-7808-2250" name="Infantry" hidden="false"/>
    <categoryEntry id="c690-72bb-6f09-e7b2" name="Infantry Teams" hidden="false"/>
    <categoryEntry id="7c0b-c97f-9d7f-9dee" name="Artillery and Anti-tank Guns" hidden="false"/>
    <categoryEntry id="dce6-cfcd-1b0c-c348" name="Walkers" hidden="false"/>
    <categoryEntry id="076a-2853-aedb-a60e" name="Tanks" hidden="false"/>
    <categoryEntry id="604e-e63f-17b6-42a3" name="Emplacements" hidden="false"/>
    <categoryEntry id="0ff1-7274-4f26-b2e4" name="Armoured Cars and Anti-aircraft Vehicles" hidden="false"/>
    <categoryEntry id="5603-1d69-6627-f29f" name="Transports and Tows" hidden="false"/>
  </categoryEntries>
  <forceEntries>
    <forceEntry id="5c00-7cd2-4b5f-be92" name="Konflikt '47 Force" hidden="false">
      <rules>
        <rule id="df14-3330-8de6-5f36" name="Force Selection" hidden="false">
          <description>Platoon structure is not enforced: build Platoons using the Force Selection rules in the Konflikt '47 rulebook (pages 164-171).</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="a038-4051-7df0-d695" name="Heroes" hidden="false" targetId="9742-c8cb-be5c-c609" primary="false"/>
        <categoryLink id="9cc9-32fc-4e96-0ae9" name="Headquarters" hidden="false" targetId="2766-5792-6715-87ac" primary="false"/>
        <categoryLink id="5e2c-6c41-d2a8-af98" name="Infantry" hidden="false" targetId="f3a3-2277-7808-2250" primary="false"/>
        <categoryLink id="35e4-1928-88b5-07a8" name="Infantry Teams" hidden="false" targetId="c690-72bb-6f09-e7b2" primary="false"/>
        <categoryLink id="486e-b242-969f-dfbb" name="Artillery and Anti-tank Guns" hidden="false" targetId="7c0b-c97f-9d7f-9dee" primary="false"/>
        <categoryLink id="245f-39cb-ea9b-3214" name="Walkers" hidden="false" targetId="dce6-cfcd-1b0c-c348" primary="false"/>
        <categoryLink id="6581-8450-62cc-74f0" name="Tanks" hidden="false" targetId="076a-2853-aedb-a60e" primary="false"/>
        <categoryLink id="ce51-4489-e106-ffec" name="Emplacements" hidden="false" targetId="604e-e63f-17b6-42a3" primary="false"/>
        <categoryLink id="4daf-af9e-e6fe-c362" name="Armoured Cars and Anti-aircraft Vehicles" hidden="false" targetId="0ff1-7274-4f26-b2e4" primary="false"/>
        <categoryLink id="da8c-5168-d513-5934" name="Transports and Tows" hidden="false" targetId="5603-1d69-6627-f29f" primary="false"/>
      </categoryLinks>
    </forceEntry>
  </forceEntries>
  <sharedRules>
    <rule id="73db-d88c-2ff9-e3cc" name="Amphibious" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="e4c5-01da-e8eb-e7b5" name="Armoured All Round" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="ffbe-4a8e-aeaf-af19" name="Augmented" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="a207-eba8-805a-13c6" name="Computational Systems" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="3d32-0cf0-1c3b-cfee" name="Computational Systems (Only if taken as Veteran and armed with Twin Light Automatic Cannons)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="0a5a-192c-a9c6-f300" name="Deadly (2)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="adff-5098-931a-044c" name="Deadly (3)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="a76a-8d3f-a84c-3b2c" name="Deadly (4)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="e2a3-03b1-27ef-ed1e" name="Fanatics" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="e79a-f07f-76ec-ffa7" name="Fast" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="1b90-ef1f-d5d6-abbb" name="Fearless" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="4a43-b4ae-67fd-f22c" name="Fieldcraft" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="0bfc-4927-92cb-0b9e" name="Fieldcraft Projections. In Close Quarters, he must exhaust a Rift Die" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="8f8f-9207-cab1-6181" name="Flak" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="f4b4-676b-1743-7453" name="Flak (Co-axial Light Automatic Cannon)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="4573-2202-4814-ba76" name="Flak (Light Automatic Cannon)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="3917-2d3f-9d7b-b790" name="Flight" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="9931-7d40-0e7d-ab47" name="Gun Shield" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="694a-b17b-db62-d338" name="Hard to Kill" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="3bcc-f536-c1ed-c40c" name="Heavy" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="eef8-541f-a01b-7183" name="Horror" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="8109-14cc-58e7-d4c4" name="Infiltrator" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="e820-3820-3285-33ca" name="Jump" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="ce51-4023-0a7e-feb5" name="Large" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="9039-6d1f-cd7d-5163" name="Light Schienenkanone (A Schienenkanone mounted on a Panther may not be Overloaded)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="1e0a-1c4e-3f64-d2de" name="Medic" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="6b50-671e-4887-fa02" name="Multi-Legged" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="f8e8-a474-2ed4-52e3" name="Multi-legged" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="beb8-2e77-7634-705e" name="Open-topped" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="b7a8-22e9-6cb1-0a31" name="Recce" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="7e19-4a59-4f30-6e22" name="Reinforced Front Armour" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="a35a-8ec8-efde-0dbb" name="Single-crew Walker" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="efc7-2794-7d5b-35b8" name="Slow" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="ee52-9550-9f49-b6b8" name="Sniper" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="67ff-40e0-96ca-120a" name="Stubborn" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="280f-e105-5284-1ffe" name="Sweeping Strike (only if equipped with a Walker Combat Blade) – When Overrunning an enemy Infantry or Artillery unit, an Onryō equipped with a Walker Combat Blade may make a Sweeping Strike instead of its usual attacks. Make a number of rolls to hit equivalent to the number of models in the overrun unit. Hits are scored on a 5+. Any hits scored have a +4 Pen modifier." publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="8d2c-3a4d-6162-f126" name="Tank Hunters" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="f895-36c5-0d26-f7cf" name="Tough Fighters" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="bf07-c4d4-4cbd-c541" name="Tough Fighters (Drugov only)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="c5d3-471a-c2d8-5b1d" name="Tough Fighters (War Dogs only)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="d2ae-bdf9-aab6-420b" name="Turn on the Spot" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="0ce5-b33c-c10a-20fa" name="Turn on the Spot (Not applicable whilst towing)" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="24a3-2075-4807-7322" name="Two-legged" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
    <rule id="3f30-6423-b296-abf5" name="Wide Formation" publicationId="43a6-4c2e-2216-675b" hidden="false">
      <description>See the Konflikt '47 rulebook.</description>
    </rule>
  </sharedRules>
  <sharedProfiles>
    <profile id="b7ad-b1ca-d7ed-0ec7" name="Rifle" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">24"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">-</characteristic>
      </characteristics>
    </profile>
    <profile id="f581-3b57-2562-ca5d" name="Pistol" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">-</characteristic>
      </characteristics>
    </profile>
    <profile id="04f6-e7b6-ca8d-f294" name="Submachine Gun (SMG)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="2991-c262-a4e9-10f3" name="Automatic Rifle" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">30"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">-</characteristic>
      </characteristics>
    </profile>
    <profile id="0160-5e1b-9ee5-c9b3" name="Assault Rifle" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">18"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="65c1-40a6-0b2a-a2ce" name="StG 44Z" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">18"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">3</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="4395-30a8-3685-9575" name="Light Machine Gun (LMG)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">36"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">4*</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team</characteristic>
      </characteristics>
    </profile>
    <profile id="1446-10d7-70f6-61a2" name="Flamethrower (Infantry)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Flamethrower</characteristic>
      </characteristics>
    </profile>
    <profile id="9b2a-313f-0971-824e" name="Thompson M1X1/2 (Normal)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault, Mode</characteristic>
      </characteristics>
    </profile>
    <profile id="ffe8-e716-3097-5a2c" name="Thompson M1X1/2 (E-Slug)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode</characteristic>
      </characteristics>
    </profile>
    <profile id="8d6d-d92d-ea4b-dfe5" name="Schwarzlicht P 08SzL Luger" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="5955-84b3-ce8a-a53a" name="Schwarzlicht MP 40SzL Schmeisser" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="b110-37ee-9815-cbcc" name="PTRS-46 Pulya-Poykbi (Mode a)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">18"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode</characteristic>
      </characteristics>
    </profile>
    <profile id="9eac-6e61-4405-470c" name="PTRS-46 Pulya-Poykbi (Mode b)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode, Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="aee1-07ee-b592-cede" name="ROKS-6 Plamya-Poykbi (Mode a)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode, Flamethrower</characteristic>
      </characteristics>
    </profile>
    <profile id="008c-215b-dd5d-150f" name="ROKS-6 Plamya-Poykbi (Mode b)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode, Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="34e9-723e-978a-da23" name="DPM Pulemet-Poykbi (Mode a)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">18"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">4</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode</characteristic>
      </characteristics>
    </profile>
    <profile id="2824-47e7-d12d-e28d" name="DPM Pulemet-Poykbi (Mode b)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode, Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="517a-2ffd-f191-bfc4" name="Anti-tank Rifle" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team</characteristic>
      </characteristics>
    </profile>
    <profile id="007c-9040-1a6f-3286" name="AT Rifle Grenade" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+3</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Shaped Charge</characteristic>
      </characteristics>
    </profile>
    <profile id="033e-1a02-403e-0395" name="PIAT (Projector, Infantry, Anti-Tank)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+5</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Shaped Charge</characteristic>
      </characteristics>
    </profile>
    <profile id="26bb-0e47-91a8-06fd" name="Bazooka" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">24"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+5</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Shaped Charge</characteristic>
      </characteristics>
    </profile>
    <profile id="e57e-d47f-95ff-7059" name="Panzerfaust / RPG-1 / ATRD / PRIAM" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+6</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Anti-tank Launchers, Shaped Charge</characteristic>
      </characteristics>
    </profile>
    <profile id="6754-0b58-a062-918b" name="Panzerschreck / Super Bazooka" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">24"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+6</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Shaped Charge</characteristic>
      </characteristics>
    </profile>
    <profile id="2663-0625-487c-8979" name="Rifle Grenade" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6-18"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Indirect Fire, HE (1")</characteristic>
      </characteristics>
    </profile>
    <profile id="d0b5-2a45-625c-989b" name="Light Mortar" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12-36"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Indirect Fire, HE (1")</characteristic>
      </characteristics>
    </profile>
    <profile id="4c54-56b9-d976-12c0" name="Medium Mortar" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12-60"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Indirect Fire, HE (2")</characteristic>
      </characteristics>
    </profile>
    <profile id="c963-bc7e-de06-c5db" name="Heavy Mortar" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12-72"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Indirect Fire, HE (3")</characteristic>
      </characteristics>
    </profile>
    <profile id="4aa2-30b6-bdbd-26ff" name="Light Howitzer" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48" (30-60")</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Howitzer, HE (2")</characteristic>
      </characteristics>
    </profile>
    <profile id="e9d8-82e1-7c3b-7166" name="Medium Howitzer" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">60" (36-72")</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Howitzer, HE (3")</characteristic>
      </characteristics>
    </profile>
    <profile id="0ec4-8f3c-62fc-8610" name="Heavy Howitzer" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">72" (42-84")</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Howitzer, HE (4")</characteristic>
      </characteristics>
    </profile>
    <profile id="d1d1-ee0f-ca21-8d09" name="Light Rocket System" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">18"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, HE (2")</characteristic>
      </characteristics>
    </profile>
    <profile id="c017-c700-2e0f-f2fe" name="Medium Rocket System" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">24"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, HE (3")</characteristic>
      </characteristics>
    </profile>
    <profile id="8146-8ad7-5c97-5eff" name="Heavy Rocket System" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">36"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, HE (4")</characteristic>
      </characteristics>
    </profile>
    <profile id="eadf-b84b-de17-72bc" name="Medium Machine Gun (MMG)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">36"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">6*</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">-</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed</characteristic>
      </characteristics>
    </profile>
    <profile id="b90b-44e5-6eca-bd06" name="Heavy Machine Gun (HMG)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">6*</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed</characteristic>
      </characteristics>
    </profile>
    <profile id="718c-53f9-ee62-86b7" name="Light Automatic Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, HE (1")</characteristic>
      </characteristics>
    </profile>
    <profile id="9fc8-4fba-2ffc-fcdc" name="Heavy Automatic Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">72"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+3</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, HE (1")</characteristic>
      </characteristics>
    </profile>
    <profile id="058c-b9a6-1c7c-07ad" name="Light AT Gun" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+4</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Anti-Tank Gun, HE (1")</characteristic>
      </characteristics>
    </profile>
    <profile id="1d6f-87fb-9724-f603" name="Medium AT Gun" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">60"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+5</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Anti-Tank Gun, HE (1")</characteristic>
      </characteristics>
    </profile>
    <profile id="b030-2f11-95e2-b88f" name="Heavy AT Gun" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">72"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+6</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Anti-Tank Gun, HE (2")</characteristic>
      </characteristics>
    </profile>
    <profile id="be90-38d1-4399-e3ef" name="Super-heavy AT Gun" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">84"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+7</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Anti-Tank Gun, HE (3")</characteristic>
      </characteristics>
    </profile>
    <profile id="eab6-db4b-6b50-140a" name="Flamethrower (Vehicle)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Flamethrower</characteristic>
      </characteristics>
    </profile>
    <profile id="1c1a-2b62-fb89-94e9" name="Heavy Tesla Rifle (Charge mode)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">18"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode, Team, Rift Weapon; Tesla Arc (1)</characteristic>
      </characteristics>
    </profile>
    <profile id="ae80-9d06-5945-c96e" name="Heavy Tesla Rifle (Pulse mode)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">3</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Mode, Assault</characteristic>
      </characteristics>
    </profile>
    <profile id="6664-fca1-c527-df64" name="M21 Light Tesla Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">30"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Tesla Arc (3)</characteristic>
      </characteristics>
    </profile>
    <profile id="00f8-d576-5405-fbf3" name="M17 Tesla Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">36"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Tesla Arc (3)</characteristic>
      </characteristics>
    </profile>
    <profile id="88cf-a24e-b667-6b66" name="M177 Dual Tesla Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+3</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Tesla Arc (1)</characteristic>
      </characteristics>
    </profile>
    <profile id="b148-3a9b-04cc-d394" name="Radium Revolver" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">HE (1"), Rift Weapon, Corrosive (D2)</characteristic>
      </characteristics>
    </profile>
    <profile id="bdc2-c39f-4815-6e04" name="Meteor Launcher" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">60"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">HE</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, HE (3"), Indirect Fire, Rift Weapon, Corrosive (D6)</characteristic>
      </characteristics>
    </profile>
    <profile id="3a8e-d7f6-4314-ad3c" name="Maschinen Schwere" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">36"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Gravity Pulse</characteristic>
      </characteristics>
    </profile>
    <profile id="de4c-b2e9-ad09-b654" name="Schwerefeld Projektor" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+4</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Gravity Pulse</characteristic>
      </characteristics>
    </profile>
    <profile id="483c-cfa7-0099-2078" name="Schienenkanone" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">96"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+8</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Hyper Velocity, Anti-Tank Gun</characteristic>
      </characteristics>
    </profile>
    <profile id="eb90-6b5a-b8b3-38ab" name="Zvukovoy Avtomat" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">3</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault, Rift Weapon; Shockwave</characteristic>
      </characteristics>
    </profile>
    <profile id="30c1-2de0-49eb-d092" name="Zvukovoy Proeyektor" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">24"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">4</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Shockwave</characteristic>
      </characteristics>
    </profile>
    <profile id="543c-b9ef-7e8c-2e97" name="Type 10 Shiboru Rifle" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">24"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Rift Weapon; Crush</characteristic>
      </characteristics>
    </profile>
    <profile id="3cbd-92ed-b638-0324" name="Type 61 Light Shiboru Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">36"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+3</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Crush</characteristic>
      </characteristics>
    </profile>
    <profile id="8591-5944-c583-81ec" name="Type 99 Shiboru Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">48"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">2</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+4</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Rift Weapon; Crush</characteristic>
      </characteristics>
    </profile>
  </sharedProfiles>
</gameSystem>
