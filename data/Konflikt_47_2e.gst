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
</gameSystem>
