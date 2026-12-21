<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<gameSystem id="79af-78f5-85b2-5ede" name="Konflikt '47 (2nd Edition)" revision="1" battleScribeVersion="2.03" authorName="Community" xmlns="http://www.battlescribe.net/schema/gameSystemSchema">
  <readme>Generated from Warlord Games army lists, December 2026 and the Konflikt '47 rulebook (2025). Each Platoon is a force: add an Assault Platoon first, then any other Platoons and a Company Command.</readme>
  <publications>
    <publication id="0e23-6873-b2f3-b34d" name="Warlord Games army lists, December 2026"/>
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
    <categoryEntry id="0b2e-3bff-097f-11cc" name="Company Commander" hidden="false"/>
    <categoryEntry id="7609-8ed8-b3aa-4552" name="Hero (may be Company Commander)" hidden="false"/>
    <categoryEntry id="cdcb-ad08-1637-e26e" name="Hero" hidden="false"/>
    <categoryEntry id="74c6-3af8-859b-9c6a" name="Platoon Commander" hidden="false"/>
    <categoryEntry id="488a-69b4-8000-b0b6" name="Basic Infantry Squad" hidden="false"/>
    <categoryEntry id="38bd-d088-0310-3fe5" name="Advanced Infantry Squad" hidden="false"/>
    <categoryEntry id="5207-a864-abc5-cc1d" name="Specialist Infantry Squad" hidden="false"/>
    <categoryEntry id="5288-9167-c78c-02a4" name="Medic" hidden="false"/>
    <categoryEntry id="6210-b2fc-d60f-61fd" name="Forward Observer" hidden="false"/>
    <categoryEntry id="87aa-7eff-0674-865a" name="Sniper Team" hidden="false"/>
    <categoryEntry id="b43a-f6d1-09a7-462e" name="Anti-tank Team" hidden="false"/>
    <categoryEntry id="e4db-ec56-4958-5883" name="Light Mortar Team" hidden="false"/>
    <categoryEntry id="5ef7-4ca0-be1f-7e49" name="Mortar Team" hidden="false"/>
    <categoryEntry id="7e3b-3975-44ef-0cf0" name="Machine Gun Team" hidden="false"/>
    <categoryEntry id="92e2-2798-f926-66d1" name="Flamethrower Team" hidden="false"/>
    <categoryEntry id="17c5-7cf5-2dfe-29dd" name="Field Artillery, Anti-aircraft, or Anti-tank Gun" hidden="false"/>
    <categoryEntry id="8753-cb51-d08d-c40f" name="Armoured Walker" hidden="false"/>
    <categoryEntry id="1721-338a-8927-1d90" name="Vehicle" hidden="false"/>
    <categoryEntry id="7e43-e078-b049-442f" name="Transport Vehicle or Tow" hidden="false"/>
    <categoryEntry id="612d-61d3-acea-4edf" name="Hero (any)" hidden="false"/>
    <categoryEntry id="f38a-ff1d-f83f-ab35" name="Company Commander (any)" hidden="false"/>
    <categoryEntry id="1303-64d4-d799-23a5" name="Specialist or Advanced Infantry Squad" hidden="false"/>
    <categoryEntry id="9d97-ad5a-8d6f-0f7b" name="Basic or Advanced Infantry Squad" hidden="false"/>
    <categoryEntry id="0d15-f4dc-4511-3da1" name="Infantry Squad" hidden="false"/>
    <categoryEntry id="45e9-2430-bc26-4a75" name="Machine Gun or Mortar Team" hidden="false"/>
    <categoryEntry id="86b1-c039-e601-991b" name="Armoured Walker or Vehicle" hidden="false"/>
    <categoryEntry id="c721-b1cf-46e0-9c1a" name="Infantry or Artillery unit" hidden="false"/>
    <categoryEntry id="40c9-4fbf-f7b5-8b6f" name="Infantry unit" hidden="false"/>
  </categoryEntries>
  <forceEntries>
    <forceEntry id="a7c0-e941-ad0a-119e" name="Assault Platoon" hidden="false">
      <constraints>
      </constraints>
      <rules>
        <rule id="586d-f6f5-b8b9-8565" name="Assault Platoon" publicationId="43a6-4c2e-2216-675b" page="168" hidden="false">
          <description>Mandatory: 1 Platoon Commander; 2 Specialist or Advanced Infantry Squads (any mix). Optional: 0–2 Specialist, Advanced or Basic Infantry Squads (any mix); 0–1 Medic; 0–1 Forward Observer; 0–1 Sniper Team; 0–1 Anti-tank Team; 0–2 Light Mortar Teams; 0–1 Transport Vehicle or Tow per Infantry or Artillery unit in the Platoon.</description>
        </rule>
        <rule id="fa68-bdcf-372c-01d2" name="Force Structure" publicationId="43a6-4c2e-2216-675b" page="166" hidden="false">
          <description>A force must comprise any number of Platoons, so long as their total Requisition Points do not exceed the agreed limit. The first Platoon must be an Assault Platoon with at least its minimum requirements. A force can only include as many of any other Platoon type as it includes Assault Platoons.</description>
        </rule>
        <rule id="812e-53a5-2f78-01db" name="Heroes" publicationId="43a6-4c2e-2216-675b" page="166" hidden="false">
          <description>A single Hero may be attached to each Platoon. If the Hero is designated as a Platoon Commander in its Army List entry, they may fill that role in the Platoon structure; otherwise they are seconded to the Platoon and do not fill a slot.</description>
        </rule>
        <rule id="a2dd-f4f6-cab7-f6e3" name="Transport Vehicles" publicationId="43a6-4c2e-2216-675b" page="166" hidden="false">
          <description>Unless otherwise noted, one Transport Vehicle may be included in any Platoon for every Infantry and Artillery unit in the Platoon.</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="6909-fde8-f6dc-4395" name="Platoon Commander" hidden="false" targetId="74c6-3af8-859b-9c6a" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="8b6c-0066-865b-3201" type="min"/>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="f32c-830e-cbd5-5faa" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="8b5f-0f52-04bd-5c79" name="Specialist or Advanced Infantry Squad" hidden="false" targetId="1303-64d4-d799-23a5" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="148c-d15f-3163-94f4" type="min"/>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="7750-95ce-d462-4e38" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="e3d8-319d-b620-82ee" name="Infantry Squad" hidden="false" targetId="0d15-f4dc-4511-3da1" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="06a4-b4df-922d-1d2c" type="min"/>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="d252-8d6a-31c0-d953" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="cd4f-9b23-47a9-55a7" name="Basic Infantry Squad" hidden="false" targetId="488a-69b4-8000-b0b6" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="6fc4-3a93-22d4-8fc2" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="99fd-44a9-d6da-e8f2" name="Advanced Infantry Squad" hidden="false" targetId="38bd-d088-0310-3fe5" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="a9f9-20b7-3ed1-a7a7" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="7e1a-81c2-7257-f835" name="Specialist Infantry Squad" hidden="false" targetId="5207-a864-abc5-cc1d" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="2169-acb8-798f-c719" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="1448-9b72-4604-6535" name="Medic" hidden="false" targetId="5288-9167-c78c-02a4" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="5a02-d201-7536-3d64" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="1078-bfd6-a0a8-87f3" name="Forward Observer" hidden="false" targetId="6210-b2fc-d60f-61fd" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="11d7-daf6-4f63-e07a" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="2c57-d062-a7d6-0e4a" name="Sniper Team" hidden="false" targetId="87aa-7eff-0674-865a" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="a10b-961b-17ef-e16b" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="754b-00fd-9d3c-67e5" name="Anti-tank Team" hidden="false" targetId="b43a-f6d1-09a7-462e" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="f8f2-a8d3-4e63-08cc" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="e23c-681b-d779-d98b" name="Light Mortar Team" hidden="false" targetId="e4db-ec56-4958-5883" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="d2af-ae2b-9eed-f077" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="e05e-f830-da06-041f" name="Hero" hidden="false" targetId="cdcb-ad08-1637-e26e" primary="false">
        </categoryLink>
        <categoryLink id="8484-3b3a-19e1-9c20" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
        <categoryLink id="279d-151a-23c8-e51a" name="Hero (any)" hidden="false" targetId="612d-61d3-acea-4edf" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="2c3f-cd77-fe6b-0d4d" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="8d60-d067-ee9d-8812" name="Transport Vehicle or Tow" hidden="false" targetId="7e43-e078-b049-442f" primary="false">
          <modifiers>
            <modifier type="increment" field="8d23-f938-6377-8969" value="1">
              <repeats>
                <repeat field="selections" scope="force" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" childId="c721-b1cf-46e0-9c1a" repeats="1" roundUp="false"/>
              </repeats>
            </modifier>
          </modifiers>
          <constraints>
            <constraint field="selections" scope="parent" value="0" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="8d23-f938-6377-8969" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="e540-c4c7-6d50-b4b4" name="Infantry or Artillery unit" hidden="false" targetId="c721-b1cf-46e0-9c1a" primary="false">
        </categoryLink>
      </categoryLinks>
    </forceEntry>
    <forceEntry id="6c07-8372-5729-6df0" name="Heavy Weapons Platoon" hidden="false">
      <modifiers>
        <modifier type="increment" field="c8df-274a-e43f-26ef" value="1">
          <repeats>
            <repeat field="forces" scope="roster" value="1" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" childId="a7c0-e941-ad0a-119e" repeats="1" roundUp="false"/>
          </repeats>
        </modifier>
      </modifiers>
      <constraints>
        <constraint field="forces" scope="roster" value="0" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" id="c8df-274a-e43f-26ef" type="max"/>
      </constraints>
      <rules>
        <rule id="61ac-e087-6531-5a8a" name="Heavy Weapons Platoon" publicationId="43a6-4c2e-2216-675b" page="169" hidden="false">
          <description>Mandatory: 1 Platoon Commander; 2 Machine Gun Teams or Mortar Teams (any mix). Optional: 0–3 Machine Gun Teams; 0–3 Mortar Teams; 0–3 Anti-tank Teams; 0–1 Transport Vehicle or Tow per Infantry or Artillery unit in the Platoon.</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="52f7-a344-0e2c-8f7e" name="Platoon Commander" hidden="false" targetId="74c6-3af8-859b-9c6a" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="3f89-2b85-1584-4377" type="min"/>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="a990-01c9-1b58-3116" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="795f-c987-6418-1fdd" name="Machine Gun or Mortar Team" hidden="false" targetId="45e9-2430-bc26-4a75" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="fbc8-5d65-5493-a368" type="min"/>
            <constraint field="selections" scope="parent" value="8" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="af88-d072-b322-ab85" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="6fe3-e057-3f37-0b3b" name="Machine Gun Team" hidden="false" targetId="7e3b-3975-44ef-0cf0" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="5" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="6357-8885-a1d6-f02c" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="6253-3d89-8949-7f5e" name="Light Mortar Team" hidden="false" targetId="e4db-ec56-4958-5883" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="5" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="ce0e-aa95-28f4-fef9" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="568c-b6ef-de58-3776" name="Mortar Team" hidden="false" targetId="5ef7-4ca0-be1f-7e49" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="5" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="cd1a-a225-f0b7-7728" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="4494-c830-1d26-141a" name="Anti-tank Team" hidden="false" targetId="b43a-f6d1-09a7-462e" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="3" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="7f4d-07f6-9b2f-b300" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="0c75-ffc4-22fb-1eea" name="Hero" hidden="false" targetId="cdcb-ad08-1637-e26e" primary="false">
        </categoryLink>
        <categoryLink id="21fc-aeb4-2678-2484" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
        <categoryLink id="2bec-99ce-10fe-6012" name="Hero (any)" hidden="false" targetId="612d-61d3-acea-4edf" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="e612-f278-5ddf-63d3" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="1120-7488-eba0-faf9" name="Transport Vehicle or Tow" hidden="false" targetId="7e43-e078-b049-442f" primary="false">
          <modifiers>
            <modifier type="increment" field="2da6-3f31-0d4d-8158" value="1">
              <repeats>
                <repeat field="selections" scope="force" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" childId="c721-b1cf-46e0-9c1a" repeats="1" roundUp="false"/>
              </repeats>
            </modifier>
          </modifiers>
          <constraints>
            <constraint field="selections" scope="parent" value="0" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="2da6-3f31-0d4d-8158" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="4f1e-1d6a-01c8-38c9" name="Infantry or Artillery unit" hidden="false" targetId="c721-b1cf-46e0-9c1a" primary="false">
        </categoryLink>
      </categoryLinks>
    </forceEntry>
    <forceEntry id="521a-ee72-d5e7-5991" name="Artillery Platoon" hidden="false">
      <modifiers>
        <modifier type="increment" field="92b5-291d-8f0c-8192" value="1">
          <repeats>
            <repeat field="forces" scope="roster" value="1" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" childId="a7c0-e941-ad0a-119e" repeats="1" roundUp="false"/>
          </repeats>
        </modifier>
      </modifiers>
      <constraints>
        <constraint field="forces" scope="roster" value="0" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" id="92b5-291d-8f0c-8192" type="max"/>
      </constraints>
      <rules>
        <rule id="43f5-85a1-4b2a-d2a4" name="Artillery Platoon" publicationId="43a6-4c2e-2216-675b" page="169" hidden="false">
          <description>Mandatory: 1 Platoon Commander; 1 Field Artillery, Anti-aircraft, or Anti-tank Gun. Optional: 0–3 Field Artillery, Anti-aircraft, or Anti-tank Guns; 0–1 Transport Vehicle or Tow per Infantry or Artillery unit in the Platoon.</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="b506-f4c7-b54f-0f41" name="Platoon Commander" hidden="false" targetId="74c6-3af8-859b-9c6a" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="c195-0f37-695f-4f71" type="min"/>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="3f36-d116-2b10-957c" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="3402-d76d-40e1-f71a" name="Field Artillery, Anti-aircraft, or Anti-tank Gun" hidden="false" targetId="17c5-7cf5-2dfe-29dd" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="8ccc-48ce-11ff-20bb" type="min"/>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="e111-7d7a-2f94-1ed0" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="dcda-0bff-e30b-e0f7" name="Hero" hidden="false" targetId="cdcb-ad08-1637-e26e" primary="false">
        </categoryLink>
        <categoryLink id="fbf8-d3a7-b74d-a67c" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
        <categoryLink id="d3d8-22d4-139d-e42f" name="Hero (any)" hidden="false" targetId="612d-61d3-acea-4edf" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="2f29-bc98-5db3-dee8" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="658d-fd88-d166-1997" name="Transport Vehicle or Tow" hidden="false" targetId="7e43-e078-b049-442f" primary="false">
          <modifiers>
            <modifier type="increment" field="f563-35aa-03de-0320" value="1">
              <repeats>
                <repeat field="selections" scope="force" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" childId="c721-b1cf-46e0-9c1a" repeats="1" roundUp="false"/>
              </repeats>
            </modifier>
          </modifiers>
          <constraints>
            <constraint field="selections" scope="parent" value="0" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="f563-35aa-03de-0320" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="3852-93f9-b264-d2e9" name="Infantry or Artillery unit" hidden="false" targetId="c721-b1cf-46e0-9c1a" primary="false">
        </categoryLink>
      </categoryLinks>
    </forceEntry>
    <forceEntry id="fafe-9abb-066d-8e8c" name="Engineer Platoon" hidden="false">
      <modifiers>
        <modifier type="increment" field="a71b-dedf-f21d-dd9b" value="1">
          <repeats>
            <repeat field="forces" scope="roster" value="1" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" childId="a7c0-e941-ad0a-119e" repeats="1" roundUp="false"/>
          </repeats>
        </modifier>
      </modifiers>
      <constraints>
        <constraint field="forces" scope="roster" value="0" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" id="a71b-dedf-f21d-dd9b" type="max"/>
      </constraints>
      <rules>
        <rule id="bdfb-0c1d-0137-fbf3" name="Engineer Platoon" publicationId="43a6-4c2e-2216-675b" page="169" hidden="false">
          <description>Mandatory: 1 Platoon Commander; 2 Basic or Advanced Infantry Squads (any mix), which must have the Engineers special rule. Optional: 0–2 Basic or Advanced Infantry Squads (any mix), which must have the Engineers special rule; 0–3 Flamethrower Teams; 0–1 Transport Vehicle or Tow per Infantry unit in the Platoon. Not checked here: that the squads have the Engineers special rule.</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="0666-a74c-ee10-77c2" name="Platoon Commander" hidden="false" targetId="74c6-3af8-859b-9c6a" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="b86d-8aaf-e437-5c34" type="min"/>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="e0ac-4eef-a6e5-90dc" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="dbbf-d744-97a9-7998" name="Basic or Advanced Infantry Squad" hidden="false" targetId="9d97-ad5a-8d6f-0f7b" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="4c65-7fa0-014b-77a4" type="min"/>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="c811-c719-80a6-9310" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="3525-8033-6029-f78b" name="Basic Infantry Squad" hidden="false" targetId="488a-69b4-8000-b0b6" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="171b-5bb4-8570-74ea" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="1cda-ef0b-b994-d222" name="Advanced Infantry Squad" hidden="false" targetId="38bd-d088-0310-3fe5" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="fdf9-f0f7-7943-ca0c" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="ccd7-ff23-7459-589d" name="Flamethrower Team" hidden="false" targetId="92e2-2798-f926-66d1" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="3" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="fd7c-be42-05aa-2ec8" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="e435-f364-2670-c1cc" name="Hero" hidden="false" targetId="cdcb-ad08-1637-e26e" primary="false">
        </categoryLink>
        <categoryLink id="e04b-359a-cec1-1eec" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
        <categoryLink id="fb6b-6a08-a2f6-afd9" name="Hero (any)" hidden="false" targetId="612d-61d3-acea-4edf" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="9358-d5bf-d958-4c9b" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="40d7-b758-af23-9d08" name="Transport Vehicle or Tow" hidden="false" targetId="7e43-e078-b049-442f" primary="false">
          <modifiers>
            <modifier type="increment" field="f4c0-0095-179d-7299" value="1">
              <repeats>
                <repeat field="selections" scope="force" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" childId="40c9-4fbf-f7b5-8b6f" repeats="1" roundUp="false"/>
              </repeats>
            </modifier>
          </modifiers>
          <constraints>
            <constraint field="selections" scope="parent" value="0" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="f4c0-0095-179d-7299" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="2360-f928-b12f-c36c" name="Infantry unit" hidden="false" targetId="40c9-4fbf-f7b5-8b6f" primary="false">
        </categoryLink>
      </categoryLinks>
    </forceEntry>
    <forceEntry id="89ff-54ea-3e0c-7f29" name="Armoured Platoon" hidden="false">
      <modifiers>
        <modifier type="increment" field="aed8-ecf8-7458-50bb" value="1">
          <repeats>
            <repeat field="forces" scope="roster" value="1" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" childId="a7c0-e941-ad0a-119e" repeats="1" roundUp="false"/>
          </repeats>
        </modifier>
      </modifiers>
      <constraints>
        <constraint field="forces" scope="roster" value="0" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" id="aed8-ecf8-7458-50bb" type="max"/>
      </constraints>
      <rules>
        <rule id="c117-f957-ff9d-6cdf" name="Armoured Platoon" publicationId="43a6-4c2e-2216-675b" page="170" hidden="false">
          <description>Mandatory: 1 Platoon Command Vehicle and 1 Vehicle, each from: Armoured Walker, Tank, Tank Destroyer, Assault Gun, Self-propelled Artillery, Anti-aircraft Vehicle, Armoured Car. Optional: 0–3 Vehicles from the same list. If the Vehicle chosen as Platoon Command Vehicle does not have the Command Vehicle special rule, it costs an additional +10 Requisition Points and gains the Command Vehicle special rule (take the Platoon Command Vehicle upgrade on it).</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="a36a-a86e-5789-52f0" name="Armoured Walker or Vehicle" hidden="false" targetId="86b1-c039-e601-991b" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="733a-c514-da66-0415" type="min"/>
            <constraint field="selections" scope="parent" value="5" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="cf24-2109-8c7b-6fe2" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="81f4-c1db-cbd1-d1cf" name="Armoured Walker" hidden="false" targetId="8753-cb51-d08d-c40f" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="5" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="2bcd-1aef-fba7-c122" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="9391-8f6a-8f17-f605" name="Vehicle" hidden="false" targetId="1721-338a-8927-1d90" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="5" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="c60b-a34a-ed25-8796" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="4525-4ec0-8555-b436" name="Hero" hidden="false" targetId="cdcb-ad08-1637-e26e" primary="false">
        </categoryLink>
        <categoryLink id="e525-f736-3331-9312" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
        <categoryLink id="70fb-d6c7-6506-5d3f" name="Hero (any)" hidden="false" targetId="612d-61d3-acea-4edf" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="8a9d-252f-b10c-d36c" type="max"/>
          </constraints>
        </categoryLink>
      </categoryLinks>
    </forceEntry>
    <forceEntry id="dce8-8b0b-330c-8c52" name="Armoured Walker Platoon" hidden="false">
      <modifiers>
        <modifier type="increment" field="43bb-f62c-9241-6f52" value="1">
          <repeats>
            <repeat field="forces" scope="roster" value="1" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" childId="a7c0-e941-ad0a-119e" repeats="1" roundUp="false"/>
          </repeats>
        </modifier>
      </modifiers>
      <constraints>
        <constraint field="forces" scope="roster" value="0" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" id="43bb-f62c-9241-6f52" type="max"/>
      </constraints>
      <rules>
        <rule id="abf2-666e-76b0-eb40" name="Armoured Walker Platoon" publicationId="43a6-4c2e-2216-675b" page="170" hidden="false">
          <description>Mandatory: 1 Armoured Walker (must be a Platoon Command Walker if any optional units are chosen). Optional: 0–2 Armoured Walkers; 0–1 Vehicle from: Armoured Walker, Tank, Tank Destroyer, Assault Gun, Self-propelled Artillery, Anti-aircraft Vehicle, Armoured Car; 0–2 Basic or Advanced Infantry Squads (any mix); 0–1 Specialist Infantry Squad; 0–1 Anti-tank Team; Transport Vehicles, 1 per Infantry unit. If the Walker chosen as Platoon Command Walker does not have the Command Vehicle special rule, it costs an additional +10 Requisition Points and gains the Command Vehicle special rule (take the Platoon Command Vehicle upgrade on it). The Platoon must include enough Transport Vehicles and/or Tows to transport all models in its Infantry units, up to one Transport Vehicle per Infantry unit; units with the Fast and/or Flight special rules do not need transport. Not checked here: the Command Walker and the transport capacity.</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="e8e4-a4ca-7f04-3fed" name="Armoured Walker" hidden="false" targetId="8753-cb51-d08d-c40f" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="0b03-7aef-0c85-03a1" type="min"/>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="8b85-fe34-fa16-535a" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="62b6-aec9-0658-a09b" name="Armoured Walker or Vehicle" hidden="false" targetId="86b1-c039-e601-991b" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="8363-472f-7133-5177" type="min"/>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="18df-5c31-e5fd-e637" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="c612-1c0d-5e26-56d9" name="Vehicle" hidden="false" targetId="1721-338a-8927-1d90" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="6890-c30d-fd8a-e04f" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="4f5b-845f-9ddc-d86a" name="Basic or Advanced Infantry Squad" hidden="false" targetId="9d97-ad5a-8d6f-0f7b" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="26c8-3317-7552-dcaa" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="bdf1-54f5-198a-4e3b" name="Basic Infantry Squad" hidden="false" targetId="488a-69b4-8000-b0b6" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="182e-b5ad-f1d4-1568" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="1d5e-18b5-2e45-7ea7" name="Advanced Infantry Squad" hidden="false" targetId="38bd-d088-0310-3fe5" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="2" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="4744-0748-619b-ad4b" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="59aa-3761-9560-103f" name="Specialist Infantry Squad" hidden="false" targetId="5207-a864-abc5-cc1d" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="4875-f28b-0a39-2abe" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="eb33-fa34-aedf-0e7c" name="Anti-tank Team" hidden="false" targetId="b43a-f6d1-09a7-462e" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="b1fc-16b4-c816-b0b1" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="1532-21b3-3deb-9ecc" name="Hero" hidden="false" targetId="cdcb-ad08-1637-e26e" primary="false">
        </categoryLink>
        <categoryLink id="7d8d-d163-f47c-9a65" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
        <categoryLink id="a30a-81a5-1974-6ce5" name="Hero (any)" hidden="false" targetId="612d-61d3-acea-4edf" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="38e6-6494-7636-4835" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="7e00-7cb6-62c6-bdc6" name="Transport Vehicle or Tow" hidden="false" targetId="7e43-e078-b049-442f" primary="false">
          <modifiers>
            <modifier type="increment" field="5276-c6cc-94b5-266c" value="1">
              <repeats>
                <repeat field="selections" scope="force" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" childId="40c9-4fbf-f7b5-8b6f" repeats="1" roundUp="false"/>
              </repeats>
            </modifier>
          </modifiers>
          <constraints>
            <constraint field="selections" scope="parent" value="0" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="5276-c6cc-94b5-266c" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="a1c4-ca17-d53b-026e" name="Infantry unit" hidden="false" targetId="40c9-4fbf-f7b5-8b6f" primary="false">
        </categoryLink>
      </categoryLinks>
    </forceEntry>
    <forceEntry id="c792-e9a6-f745-4cf3" name="Recce Infantry Platoon" hidden="false">
      <modifiers>
        <modifier type="increment" field="cec2-b434-717e-1293" value="1">
          <repeats>
            <repeat field="forces" scope="roster" value="1" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" childId="a7c0-e941-ad0a-119e" repeats="1" roundUp="false"/>
          </repeats>
        </modifier>
      </modifiers>
      <constraints>
        <constraint field="forces" scope="roster" value="0" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" id="cec2-b434-717e-1293" type="max"/>
      </constraints>
      <rules>
        <rule id="86f7-6aae-5ebe-10e7" name="Recce Infantry Platoon" publicationId="43a6-4c2e-2216-675b" page="171" hidden="false">
          <description>Mandatory: 1 Platoon Commander; 1 Basic or Advanced Infantry Squad. Optional: 0–3 Basic or Advanced Infantry Squads (any mix); 0–1 Specialist Infantry Squad; 0–1 Forward Observer; 0–1 Anti-tank Team; Transport Vehicles, 1 per Infantry unit. The Platoon must include enough Transport Vehicles and/or Tows to transport all models in its Infantry units, up to one per Infantry unit; units with the Fast and/or Flight special rules do not need transport. All Transport Vehicles must have the Recce special rule, or be given it at +10 Requisition Points each, even if their entry does not normally allow it. Not checked here: the transport capacity and the Recce requirement.</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="1aad-3246-cd26-e5ab" name="Platoon Commander" hidden="false" targetId="74c6-3af8-859b-9c6a" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="f7a2-50e3-70f2-aef2" type="min"/>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="0e18-0399-4788-2e92" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="92b8-020b-7afa-1f60" name="Basic or Advanced Infantry Squad" hidden="false" targetId="9d97-ad5a-8d6f-0f7b" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="9755-fa5f-4bf1-cb1a" type="min"/>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="0e07-4cf0-b8b5-e688" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="f528-dbdb-3d31-9d84" name="Basic Infantry Squad" hidden="false" targetId="488a-69b4-8000-b0b6" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="40a9-3a20-344d-47be" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="c9c6-a692-7d28-c5b8" name="Advanced Infantry Squad" hidden="false" targetId="38bd-d088-0310-3fe5" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="4" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="4e72-6b69-6eae-723f" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="1b43-2752-e72c-867e" name="Specialist Infantry Squad" hidden="false" targetId="5207-a864-abc5-cc1d" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="55d1-0abf-a41d-d694" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="0f84-2c05-c089-e741" name="Forward Observer" hidden="false" targetId="6210-b2fc-d60f-61fd" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="cfca-931a-d11b-d585" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="0445-84f9-bb02-f7f8" name="Anti-tank Team" hidden="false" targetId="b43a-f6d1-09a7-462e" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="2943-6a8a-208c-c604" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="e6a3-f6f4-c596-fda6" name="Hero" hidden="false" targetId="cdcb-ad08-1637-e26e" primary="false">
        </categoryLink>
        <categoryLink id="4ed3-7b41-5750-c3f6" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
        <categoryLink id="f754-f85e-b04f-3997" name="Hero (any)" hidden="false" targetId="612d-61d3-acea-4edf" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="ef18-3e08-0b4c-9d73" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="14e8-17ef-f6a9-6fd6" name="Transport Vehicle or Tow" hidden="false" targetId="7e43-e078-b049-442f" primary="false">
          <modifiers>
            <modifier type="increment" field="fd9f-9ba9-5495-8b3e" value="1">
              <repeats>
                <repeat field="selections" scope="force" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" childId="40c9-4fbf-f7b5-8b6f" repeats="1" roundUp="false"/>
              </repeats>
            </modifier>
          </modifiers>
          <constraints>
            <constraint field="selections" scope="parent" value="0" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="fd9f-9ba9-5495-8b3e" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="8308-f71b-6354-d562" name="Infantry unit" hidden="false" targetId="40c9-4fbf-f7b5-8b6f" primary="false">
        </categoryLink>
      </categoryLinks>
    </forceEntry>
    <forceEntry id="de82-92a7-62b9-278c" name="Company Command" hidden="false">
      <constraints>
        <constraint field="forces" scope="roster" value="1" percentValue="false" shared="true" includeChildSelections="false" includeChildForces="true" id="e49c-f93a-eede-e5c0" type="max"/>
      </constraints>
      <rules>
        <rule id="7d30-028e-6192-e664" name="Company Command" publicationId="43a6-4c2e-2216-675b" page="166" hidden="false">
          <description>A force can include a single Company Commander, who is not part of any Platoon. This can often be a Hero model or Rift unit, as indicated in the relevant Army List entries.</description>
        </rule>
      </rules>
      <categoryLinks>
        <categoryLink id="85d7-bee6-7269-d872" name="Company Commander (any)" hidden="false" targetId="f38a-ff1d-f83f-ab35" primary="false">
          <constraints>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="362c-fac1-99b5-03c3" type="min"/>
            <constraint field="selections" scope="parent" value="1" percentValue="false" shared="true" includeChildSelections="true" includeChildForces="false" id="81a3-43d1-f039-32cb" type="max"/>
          </constraints>
        </categoryLink>
        <categoryLink id="fb73-160d-4211-8d3b" name="Company Commander" hidden="false" targetId="0b2e-3bff-097f-11cc" primary="false">
        </categoryLink>
        <categoryLink id="c6e8-c8e1-6790-4c0d" name="Hero (may be Company Commander)" hidden="false" targetId="7609-8ed8-b3aa-4552" primary="false">
        </categoryLink>
      </categoryLinks>
    </forceEntry>
  </forceEntries>
  <sharedRules>
    <rule id="73db-d88c-2ff9-e3cc" name="Amphibious" publicationId="43a6-4c2e-2216-675b" page="128" hidden="false">
      <description>An Amphibious Vehicle can move directly forward over otherwise Impassable deep water at half speed by means of an Advance Order. Whilst moving over water, an Amphibious Vehicle cannot reverse or pivot, and will ignore any rules that will oblige it to reverse or go Down. If Immobilised whilst in the water, an Amphibious Vehicle is destroyed together with any occupants.</description>
    </rule>
    <rule id="3813-2992-3be5-9d35" name="Anti-Tank Gun" publicationId="43a6-4c2e-2216-675b" page="77" hidden="false">
      <description>Anti-tank Guns are designed to accurately target Vehicles through improved sights. All Anti-tank Guns get an additional modifier of +1 to hit Vehicles when shooting with a Fire Order (including Ambush and Reaction Fire).</description>
    </rule>
    <rule id="2e2c-1172-6abf-b5f6" name="Anti-tank Launchers" publicationId="43a6-4c2e-2216-675b" page="77" hidden="false">
      <description>Anti-tank Launchers are disposable weapons that a unit can only fire a limited number of times. For example, the Panzerfaust is a rocket-propelled anti-tank grenade that has been so successful for the Axis that it has been copied by all belligerents. If a unit of Infantry is equipped with Anti-tank Launchers, then one model in the unit per Order issued is allowed to fire an Anti-tank Launcher in place of its usual weapon.

If the owning player desires, the unit can opt to fire off all of its Anti-tank Launchers in the same turn, keeping none back for use in later turns. In this case roll a D6 to determine how many models can use Anti-tank Launchers this turn and mark the unit as ‘out of ammo’ for its Anti-tank Launchers. If the number rolled exceeds the number of models in the unit, reduce the result accordingly.

Roll to determine the number of shots before declaring a target for the firing unit (this could be two different target units if taking advantage of the High Penetration Weapons rule).</description>
    </rule>
    <rule id="e4c5-01da-e8eb-e7b5" name="Armoured All Round" publicationId="43a6-4c2e-2216-675b" page="128" hidden="false">
      <description>No additional Penetration Modifiers for shooting at the Sides, Rear, or from above, apply against Vehicles with Armoured All Round.</description>
    </rule>
    <rule id="298b-7b6d-5875-5aaf" name="Assault" publicationId="43a6-4c2e-2216-675b" page="77" hidden="false">
      <description>This weapon suffers no penalty ‘to hit’ when moving and shooting. In addition, Infantry models armed with an Assault weapon count as Tough Fighters (see page 106).</description>
    </rule>
    <rule id="ffbe-4a8e-aeaf-af19" name="Augmented" publicationId="43a6-4c2e-2216-675b" page="102" hidden="false">
      <description>Augmentations allow certain units to wield heavy weapons as easily as infantry weapons. Augmented units ignore the Fixed and Team Weapon special rules for weapons they carry.</description>
    </rule>
    <rule id="a185-1a5c-78e5-b144" name="Command Vehicle" publicationId="43a6-4c2e-2216-675b" page="128" hidden="false">
      <description>The Command Vehicle adds a Morale Value bonus of +1 to itself and to any other friendly Vehicle within 12" (this is not cumulative with other Morale Value bonuses and/or other Command Vehicles).

In addition, it can also assign an Order to one other friendly Vehicle within 12", as long as that Vehicle is not a Command Vehicle, as described by Snap to Action! on page 94. Command Vehicles count as Platoon Commanders for the purpose of receiving Orders from other Officers.</description>
    </rule>
    <rule id="ad1e-b066-7a59-a884" name="Corrosive (DX)" publicationId="43a6-4c2e-2216-675b" page="83" hidden="false">
      <description>When executing a Fire or Advance Order (including when resolving an Ambush) a unit with Corrosive weapons can opt to exhaust their Rift Die to increase the Pen of its Corrosive weapons against targets by the die type indicated.</description>
    </rule>
    <rule id="3b2c-1f93-82f0-ab48" name="Crush" publicationId="43a6-4c2e-2216-675b" page="83" hidden="false">
      <description>When executing a Fire or Advance Order (including when resolving an Ambush) a unit with Crush weaponry can opt to exhaust a Rift Die to generate a Crush effect.

Crush weapons that roll hits with all of their shots automatically inflict one additional hit on the target at the same Pen with no to hit roll required.

If a Vehicle model is hit by all of the shots from a Crush weapon add the Pen values together (including the bonus hit) and roll for damage as a single hit with that Pen modifier.</description>
    </rule>
    <rule id="7eac-9eeb-685e-5856" name="Deadly (X)" publicationId="43a6-4c2e-2216-675b" page="102" hidden="false">
      <description>Some combatants are extremely formidable at close quarters due to a variety of enhancements such as preternatural speed or strength. When in Close Quarters combat, Deadly (X) models roll X number of dice as indicated in brackets to damage Infantry or Artillery units, or X number of dice as indicated in brackets to hit Vehicle units. For instance, Deadly (2) models would roll two dice each in Close Quarters combat.

If a unit of Deadly models wins an Assault and scores damage against an Armoured Vehicle, determine the damage results as for weapons with a Pen value of +1 or more (rather than automatically rolling on the Superficial Damage Results Table).

Deadly units can also benefit from the rule for being equipped with Assault weapons to gain an additional die. For example, a model with Deadly (2) armed with an SMG would roll 3 dice to damage in Close Quarters combat.</description>
    </rule>
    <rule id="75e8-dd67-cd4b-5f7a" name="Engineers" publicationId="43a6-4c2e-2216-675b" page="102" hidden="false">
      <description>Units of Engineers are equipped with explosives and other specialised gear for destroying battlefield fortifications and defences. When a unit of Engineers assaults a Building, the defenders cannot benefit from the Defensive Position bonus.</description>
    </rule>
    <rule id="e2a3-03b1-27ef-ed1e" name="Fanatics" publicationId="43a6-4c2e-2216-675b" page="102" hidden="false">
      <description>Fanatics will die fighting rather than flee or surrender. If forced to take a Morale Check, they ignore negative Morale modifiers from Pin Markers, so long as the unit includes at least two models. Should the unit be reduced to one model, the unit must make the check as normal. Remember that Order Tests are not Morale Checks, and are therefore modified as normal.

Fanatics units with at least two models left are not routed and destroyed when they have a number of Pin Markers equal to or higher than their Morale Value. When a Fanatics unit is defeated in Close Quarters fighting and it still has at least two models remaining, the fight counts as a draw instead and another round is immediately fought. If the second round is also a draw, both units are Locked in Close Quarters.</description>
    </rule>
    <rule id="e79a-f07f-76ec-ffa7" name="Fast" publicationId="43a6-4c2e-2216-675b" page="103" hidden="false">
      <description>On the battlefields of Konflikt ’47 the ability to out-pace ordinary infantry is often key and some units can reliably do just that often due to their bestial nature. A unit of Fast models can move 8" with an Advance Order and 16" with a Run Order, with the same movement rules and restrictions for Infantry.</description>
    </rule>
    <rule id="4420-7eef-dd1b-f831" name="Fast (Vehicle)" publicationId="43a6-4c2e-2216-675b" page="128" hidden="false">
      <description>Some Vehicles have superior engines, suspensions, or transmission. A Vehicle that is designated as Fast has a basic move rate of 12" on an Advance Order and 24" on a Run Order.</description>
    </rule>
    <rule id="1b90-ef1f-d5d6-abbb" name="Fearless" publicationId="43a6-4c2e-2216-675b" page="103" hidden="false">
      <description>Certain units are unshakeable in their resolve, their minds so consumed with belief, patriotism, insanity, or battle lust that they are immune to the effects of Morale and Pinning. Fearless units can never be Pinned and ignore any Morale Check they are called upon to make. In addition, these troops don’t suffer from the Tank Fear rule when assaulting fully-enclosed Armoured Vehicles.

Units that have the Fearless special rule will never accept defeat at Close Quarters combat. If a Fearless unit is defeated in Close Quarters and it still has any models remaining, treat the result as a draw instead and another round is immediately fought. If the second round is also a draw, both units are Locked in Close Quarters.</description>
    </rule>
    <rule id="4a43-b4ae-67fd-f22c" name="Fieldcraft" publicationId="43a6-4c2e-2216-675b" page="104" hidden="false">
      <description>These units are rigorously trained and equipped for traversing different types of difficult terrain, and therefore treat Rough Ground as Open Ground instead. This includes when the unit Assaults an enemy unit through Rough Ground, thus negating the Defensive Position bonus.</description>
    </rule>
    <rule id="fc21-c2c0-a95d-ce9d" name="Fixed" publicationId="43a6-4c2e-2216-675b" page="78" hidden="false">
      <description>This weapon is too heavy and cumbersome to be moved easily, it probably has a substantial mount and the chances are that its ammunition is equally hard to lug about. These weapons are ideally fired from a stationary position once set up, and if moved about, their effectiveness is reduced. The following exceptions apply to Fixed weapons.

When ordered to Fire, Fixed weapons can only target an enemy unit that lies at least partially within their Front arc (i.e. within an angle of 45° to each side of their barrel as shown in Diagram 14). Targets outside of this arc cannot be shot at with a Fire Order.

When ordered to Advance, Fixed weapons do not move from their position, but can instead be rotated on the spot to face any direction, and can then fire, suffering the normal -1 to hit for Fire on the Move.

When ordered to Run, Fixed weapons that are carried and crewed by Infantry Teams can move up to the normal distance for Infantry, taking into account Terrain as normal.

Fixed weapon units can never Assault other units. If assaulted by an enemy, the weapon model itself is ignored. The crew models are assaulted as normal.

Additional rules for Artillery Fixed weapons are listed in the Artillery section on page 107.</description>
    </rule>
    <rule id="8f8f-9207-cab1-6181" name="Flak" publicationId="43a6-4c2e-2216-675b" page="96" hidden="false">
      <description>All enemies with the Flak special rule automatically fire at the attacking aircraft if the token or model lies within their range and arc of fire (nothing can block Line of Sight to the target because the target is plainly visible in the sky). Flak units fire regardless of whether or not they have already executed an Order that turn. Flak fire does not require an Order to be assigned, and takes place outside of the normal turn sequence.

Pintle-mounted Machine Guns have the Flak special rule, and firing a Flak weapon against an attacking aircraft does not halve its number of Shots, or make the Vehicle count as Open-topped for the turn – it is assumed the crew buttons up again after the Air Strike is concluded. Similarly, any Flak units that are in Ambush retain that status if they shoot at an aircraft. However, any units that are Hidden (as described in the Scenario section) lose their Hidden status if they shoot at aircraft.

Friendly Flak units must test to hold their fire against attacking aircraft if they are in arc and range of the marked position. Roll a D6 for each Flak unit. To successfully hold their fire Inexperienced units must roll a 4+, Regular units a 3+, and Veteran units a 2+. Units that do not manage to hold their fire will shoot at the incoming aircraft as if it were an enemy. If a Rookie Pilot result was rolled on the Air Strike Chart, this test is automatically failed – all Flak weapons in range and in arc open fire automatically!

When firing Flak, measure the range between the shooter and target ignoring everything in between. Flak weapons from units that are not Pinned hit on 5+, those from Pinned units hit on 6 – no other modifiers apply. If an HE weapon scores a hit, multiply the hit as you would for a hit against a unit inside a Building (for example, a hit from a Light Automatic Cannon would cause D3 hits).

Do not roll to damage the aircraft, instead just tally up the number of hits scored in total by all Flak weapons that fired at it. If this total is 7 or more, then the aircraft has been shot down or forced to abort the attack – the aircraft marker or model is removed. Otherwise, proceed with the ground attack as normal.</description>
    </rule>
    <rule id="83a1-4a21-e20e-a086" name="Flamethrower" publicationId="43a6-4c2e-2216-675b" page="79" hidden="false">
      <description>Hits from Flamethrowers allow no Cover Saves. This makes Flamethrowers especially effective against troops in Bunkers or behind Cover, as well as troops on a Down Order, which is not a good defence against flaming liquids being sprayed over the area. When shooting with a Flamethrower, roll a single die to hit as normal, but if you score a hit, it is multiplied into D6 hits in the case of an Infantry Flamethrower, or D6+1 hits in the case of a Vehicle Flamethrower.

Flamethrowers always hit the Top Armour of Vehicles – this represents the tendency of burning liquid to seep through hatches and other openings. Also, Flamethrowers don’t rely on kinetic energy to penetrate a target’s armour, so their Pen is not modified by range.

Any unit hit by a Flamethrower takes 1 Pin Marker because it has been hit, and a further D3 Pin Markers to account for the unbridled terror unleashed upon it, for a total of D3+1 Pin Markers on the target.

Any unit firing a Flamethrower (whether Infantry or Vehicle) also receives 1 Pin Marker, whether they hit or missed the target. This represents the danger and confusion these weapons inflict on the operators themselves. A unit hit by a Flamethrower must make a Morale Check once firing has been worked out and Pin Markers allocated, regardless of the number of casualties caused, and even if none were caused. A unit failing this check is destroyed immediately – its morale completely shattered. Vehicles failing their Morale Check in this way are abandoned and considered destroyed.

After an Infantry model fires an Infantry Flamethrower, roll a D6. On a result of 1 or 2, the Flamethrower has run out of fuel and is now useless. If this happens, the model carrying the Flamethrower counts as being armed with a Pistol instead for the remainder of the game.

After shooting with a Vehicle-mounted Flamethrower, roll a D6 (or a die for each Flamethrower fired, if the Vehicle has more than one). On a result of 1 or 2, that Flamethrower has run out of fuel and is now useless. This does not otherwise affect the Vehicle.

When rolling on the Damage Effects Chart (see page 119) against a Vehicle equipped with Flamethrowers, add an extra +1 modifier to the roll. This represents the increased risk to the Vehicle from carrying around so much volatile fuel for the Flamethrower.</description>
    </rule>
    <rule id="3917-2d3f-9d7b-b790" name="Flight" publicationId="43a6-4c2e-2216-675b" page="103" hidden="false">
      <description>Whether through leathery pinions or personal jet packs, several units are capable of taking flight across short distances on the battlefield. Such units can use powered leaps to quickly clear intervening obstacles without leaving themselves as a tempting target by hovering in the air for too long. When using Flight, models move up to 12" on an Advance Order and 18" on a Run Order, and ignore all terrain while moving including Obstacles (unless they are specifically configured to counter Flight). If, when using Flight, a unit Runs, it must land in Open Ground at the end of its move; if an Advance move is used, it may land in Rough Ground. A unit with Flight is not obliged to make use of this special rule – for instance, if it wishes to make an Assault against a unit in Rough Ground, which is not normally accessible using a Run Order whilst using Flight. In these cases they move as per normal infantry of their type.

Flight units have special rules for entering and exiting Buildings (see the Buildings section on page 133 for more details). In the case of Buildings with a flat roof, a Flight unit can move directly onto it from any direction.

Units using Flight can be targeted by Ambush Fire as normal, but may usually only be subject to an Ambush Charge at the beginning or end of their move; i.e., they either begin or end their movement within 6" of an enemy unit on Ambush. The exception is if the Ambushing unit also has the Flight special rule, in which case it may interrupt a unit moving using Flight at any point if it comes within 6".

A Flight unit moving onto the table from Reserve using Run or Advance Orders can deploy directly to any point on the tabletop by dropping from above. The Flight unit may not move any further as part of the same Order if it deploys in this way. The arrival location must be in Open Ground, and arriving models may not be placed within 1" of friendly or enemy models.

Enemy units within 12" that have not already received an Order that turn can react by opening fire against the Flight unit. For each unit reacting this way, the owning player takes an Order Die from the Dice Bag and instructs their unit to Fire (no Order Test is needed, even if the unit is Pinned). Calculate the range from the Flight unit’s arrival position, but no Line of Sight is required and Cover is ignored. If the Flight unit deployed using a Run Order the firers suffer an additional -1 penalty to their ‘to hit’ rolls.</description>
    </rule>
    <rule id="af08-6603-1f83-1f44" name="Gravity Pulse" publicationId="43a6-4c2e-2216-675b" page="83" hidden="false">
      <description>When executing a Fire or Advance Order (including when resolving an Ambush) a unit with Gravity Pulse weapons can opt to exhaust a Rift Die to generate a Gravity Pulse effect. This uses the 3" diameter template. Place the template anywhere within range and Line of Sight of the Projektor (note a Line of Fire is not needed), then roll to hit each model underneath it with the number of Shots indicated for the weapon. If a Vehicle model is hit by multiple shots from the Gravity Pulse, add the Pen values together and roll for damage as a single hit with that Pen modifier.

Cover saves and benefits from Down Orders do not apply against a Gravity Pulse. Shots against Vehicles strike the Top Armour. Any unit that is hit by a Gravity Pulse template suffers D2 Pin Markers.

Overload. A Gravity Pulse can be Overloaded by exhausting a Surging Rift Die. During an Overload attack, the Gravity Pulse increases its Shots value by 1. The unit making the Overload attack suffers D2 Pin Markers immediately after the attack has been concluded.</description>
    </rule>
    <rule id="3d81-c9b0-c78a-cb4b" name="Green" publicationId="43a6-4c2e-2216-675b" page="104" hidden="false">
      <description>Green troops might run at the first shot fired – or they might surprise the enemy by proving remarkably fierce or resistant. Either way, they are unpredictable. Green units are Inexperienced and therefore have a Morale Value of 8.

The first time the unit suffers a casualty, roll a die (after taking any Morale Checks caused by the attack). On a roll of a 1, the unit suffers an additional D6 Pin Markers and immediately goes Down – if it has already received an Order this turn, flip the Order Die to Down; otherwise retrieve an Order Die from the Dice Bag and immediately issue a Down Order to the Green unit. On a roll of 2, 3, 4, or 5, the unit fights on as you would expect – no further account is made of the fact it is Green. On a 6, the unit is immediately up-rated to Regular with a Morale Value of 9 for the rest of the battle.</description>
    </rule>
    <rule id="9931-7d40-0e7d-ab47" name="Gun Shield" publicationId="43a6-4c2e-2216-675b" page="108" hidden="false">
      <description>If a gun is equipped with a Gun Shield, the crew counts as being in Soft Cover against hits from weapons without a Penetration Bonus that come from models within the Front arc of the gun.</description>
    </rule>
    <rule id="86d5-2195-8fe6-8b22" name="HE" publicationId="43a6-4c2e-2216-675b" page="80" hidden="false">
      <description>Some weapons can only fire HE shots, with their Pen value indicated as HE. Some weapons, for instance Anti-tank Guns, can fire either anti-tank shots (using the Pen value indicated) or HE shots. The player must declare which type of shot the weapon is firing when they declare the target.

HE (X) refers to the diameter of the explosion caused by the round (see the chart on the right). When firing an HE weapon, declare a target unit and roll to hit in the same way as for a normal shot. If the target is hit by an HE shot, use the appropriate template to determine how many models in the unit have been hit.

First pick a point to place the centre of the template on. This can be anywhere so long as the template covers as many models as possible in the target unit, and it does not clip any friendly models. If the target consists of a single model the template must be centred on that model.

Count the number of models even partially clipped by the template. This is the number of hits caused on the target unit. If you clip another enemy unit, they will take hits in the same way.

A unit shot at by HE can react in the usual way, and can be issued a Down Order if it has not already executed an Order for the turn. If the target unit has a Down Order assigned to it, halve the number of HE hits it takes (rounding up). Remember that Down Orders have no effect against shots at Point-blank range!

The number of Pin Markers caused by hits from HE weapons is generated randomly by rolling a D2 or D3 depending on the HE value of the weapon being fired, as shown on the chart above, rather than the usual single Pin Marker.

Models that are hit get their Cover Saves as normal. The Penetration Bonus of HE shells, which is applied on the roll to damage for all targets hit, also varies with the HE values – larger and more powerful shells having higher values. This is also shown on the chart above. However, HE shells don’t rely on the kinetic energy of the shell itself to penetrate a target’s armour, so they don’t suffer the -1 penalty when hitting an armoured target at long range, nor the +1 Pen for Point-blank range.

When a unit capable of shooting HE or Anti-tank shots is given an Ambush Order the player must specify the kind of round loaded. The unit cannot change from one type of round to another until a further Order is issued, though this could be another Ambush Order if desired.

Some units or weapons are capable of firing a number of HE shots simultaneously – a good example is an Automatic Cannon shooting two small HE shells every time it’s fired.

In these cases, roll all the dice to hit first, then for every hit scored place one template on the target unit as described previously, and add together the total number of models covered or clipped by all the templates to determine the total number of hits.

Keep in mind that each model can only be hit once, even if under more than one template. This means the maximum number of hits you can score is equal to the number of models in the target unit (this is still halved if the unit has received a Down Order).

Units hit by multiple HE shots like this only suffer a single batch of multiplied Pin Markers, i.e. D2 or D3.</description>
    </rule>
    <rule id="694a-b17b-db62-d338" name="Hard to Kill" publicationId="43a6-4c2e-2216-675b" page="104" hidden="false">
      <description>Some Rift-enhanced biologies and exotic technologies can render a target extremely hard to kill. This might be due to lightning reflexes, preternatural constitution, reality-warping abilities, or a combination of such traits. The practical reality is they can survive devastating hits and keep fighting. Hard to Kill units add +2 to their roll for Cover Saves, and receive a 5+ ‘Hard to Kill’ save against damage when in the open or in Close Quarters. Hard To Kill units gain no additional bonus to Cover Saves for being on Down Orders, but they do still benefit from the 50% reduction to HE hits against them.</description>
    </rule>
    <rule id="3bcc-f536-c1ed-c40c" name="Heavy" publicationId="43a6-4c2e-2216-675b" page="104" hidden="false">
      <description>Heavy units are strong enough to wield squad support weapons like LMGs and Flamethrowers single-handedly without needing a Loader to assist them. Heavy units ignore the Team Weapon special rule for weapons they carry.</description>
    </rule>
    <rule id="eef8-541f-a01b-7183" name="Horror" publicationId="43a6-4c2e-2216-675b" page="104" hidden="false">
      <description>By and large, troops have become hardened against the many shocks and terrors of the Konflikt ’47 battlefield. Some foes, however, still induce the kind of blood-curdling horror that can freeze the blood and loosen the bowels. Enemy units must pass a Morale Check in order to react by shooting at an assaulting unit that has the Horror special rule.</description>
    </rule>
    <rule id="9eba-17e4-0dba-cac9" name="Howitzer" publicationId="43a6-4c2e-2216-675b" page="81" hidden="false">
      <description>This weapon can either shoot directly at a target drawing its Line of Fire ‘over open sights’ in the normal way, or it can shoot Indirect Fire as described overleaf. When firing over open sights it has no minimum range. When using Indirect Fire, a Howitzer has a minimum range. This is shown in brackets on the Weapons Chart – for example, Light Howitzers have a minimum range of 30".

If a Howitzer switches from Indirect Fire to Direct Fire and then returns to Indirect Fire, whether or not against the same target, the ‘Ranging In’ sequence is reset.</description>
    </rule>
    <rule id="6b6c-f86e-3232-c3ac" name="Hyper Velocity" publicationId="43a6-4c2e-2216-675b" page="84" hidden="false">
      <description>When executing a Fire or Advance Order (including when resolving an Ambush) a unit with Hyper Velocity weapons can opt to exhaust a Rift Die to generate a Hyper Velocity shot.

A Hyper Velocity shot gets an additional +1 ‘to hit’ modifier and +1 Pen. Hyper Velocity shots ignore Cover Saves. When a Hyper Velocity shot scores Full Damage on a Vehicle, the damage is always counted as Massive Damage instead, even if the total Pen Value would normally be insufficient to do so.

Furthermore, when a hit is scored with a Hyper Velocity shot, it may punch straight through the target unit into a second unit behind. When measuring for range as normal (i.e. to the closest visible model in the target unit), extend the measurement in a 1" wide straight line 12" beyond. If this line crosses another unit (friend or foe), then it may also be impacted.

Determine whether there is a second target unit before the first unit reacts, including any use of the Recce special rule. Roll to hit this second unit as if it had been targeted by a normal attack from the firing weapon (i.e. the second attack does not benefit from Hyper Velocity), with the exception that it also ignores Cover Saves. A second unit targeted in this way cannot react in any way.

Overload. A Hyper Velocity weapon Overloaded by exhausting a Surging Rift Die gains +2 ‘to hit’ and +2 Pen, but the firing unit suffers D3 Pin Markers afterwards as a consequence.</description>
    </rule>
    <rule id="133b-054f-8db9-43fb" name="Indirect Fire" publicationId="43a6-4c2e-2216-675b" page="82" hidden="false">
      <description>The Indirect Fire special rule refers to weapons that shoot HE shells ‘indirectly’, which is to say they lob a shot high in the air to land on top of the target unit. These Indirect Fire weapons cannot hit targets within their minimum range. If a target is found to be within this minimum range, the shot misses automatically and is ignored. The crew of an Indirect Fire weapon must still be able to see their target unit to shoot, unless a Spotter is employed – see below. However, the crew can direct their fire against a target even if friends are in the way, as shots pass far over the heads of intervening friendly troops because of the high trajectory.

When firing using Indirect Fire, a 6 is required to hit, regardless of any modifier. In the following turn, if the shooter receives a Fire Order and if the

Some Indirect Fire Weapons Teams can be provided with a ‘Spotter’ as indicated in those units’ Army List entries. A Spotter is always a single, Unarmed, model.

The Spotter is part of the Mortar or Artillery unit that purchased it, but is always treated separately and is not one of the crew. They cannot be placed within coherency of the weapon crew – their role is to lie in some forward position from where they can relay target coordinates to the crew, directing their fire using either a radio or fixed line. No separate Order Die is provided (the gun and its Spotter count as a single unit).

During a turn either the weapon crew or the Spotter can be given an Order – but not both. Spotters can never Assault or fire any weapon against enemy units. A Spotter that has not been assigned an Order Die always counts as Down, as they will indeed lie flat on the ground for most of the time except when moving.

If an Indirect Fire weapon is fired by Veteran or Regular crew, then the crew are assumed to be able to also see whatever any Spotter (or Forward Observer) in your force can see. target unit has not moved from their position, a hit is scored on a 5+ instead (to count as having ‘moved’, all models in the target unit must be at least 2" from the positions they were in when last fired upon by the Indirect Fire weapon). This is known as ‘Ranging In’.

If the shooter continues to execute Fire Orders under the same conditions given above (i.e. the target does not move), a hit is scored on a 4+ in the next turn, then 3+, and finally 2+ in all subsequent turns.

If the shooter receives any order other than Fire or the target moves, the Ranging In process is reset. However, if a hit is scored in any turn, the shooter is ‘Zeroed In’ on the target and, as long as the target unit does not move from its position, and

Note, however, that a Spotter can only spot for a single Indirect Fire weapon per Game Turn.

If the firing weapon switches to using a different Spotter in a following turn, this resets the Ranging In process.

Should their associated Weapons Team or Artillery piece be destroyed, then the Spotter is also removed as a casualty – they abandon their post and make their way back to their own lines without taking any further part in the battle. Spotters are always ignored for the purposes of calculating victory conditions.

If the Spotter is destroyed, this makes no difference to the Weapons Team or Artillery crew, other than that their aim can no longer be guided by the Spotter. If an Indirect Fire weapon is in the process of Ranging In against a target as described above and the Spotter is killed, the weapon can continue to fire on the target, hitting on the same required dice score as its previous shot.

All Spotters have the Infiltrator special rule (see page 104). the shooter only executes Fire Orders, all further shots hit on 2+, even if the target unit is no longer in Line of Sight for any reason.

Units hit by Indirect Fire receive no Cover Saves of any kind. However, if the target unit is or goes Down when shot at with Indirect Fire, the number of hits suffered is still halved.

Weapons cannot be fired indirectly by a unit that was in Ambush that turn – Indirect Fire takes time.

When fired against Vehicles, Hits from Indirect Fire weapons always strike the vulnerable Top Armour, counting the +1 Penetration modifier to damage regardless of the actual position of the firer. If an Open-topped Armoured Vehicle is hit by Indirect Fire add the +1 Penetration modifier to the damage roll, and also add +1 to the die roll on the Damage Results table (see page 119).</description>
    </rule>
    <rule id="8109-14cc-58e7-d4c4" name="Infiltrator" publicationId="43a6-4c2e-2216-675b" page="104" hidden="false">
      <description>This covers both small units trained to deploy head of the main force, like scouts, as well as snipers and other small teams that were adept at disguising themselves and other stealth-based operations. If a unit with Infiltrator takes a Cover Save while it does not have an Advance or Run Order Die assigned to it, it receives an additional +1 to the roll. In addition, the unit might benefit from special deployment rules, as detailed in the scenario being played (see page 151).</description>
    </rule>
    <rule id="e820-3820-3285-33ca" name="Jump" publicationId="43a6-4c2e-2216-675b" page="128" hidden="false">
      <description>Some Vehicles have the ability to jump considerable distances with the aid of boosters or gravity repulsors. A Vehicle can choose to use Jump movement when on Run or Advance Orders. A Vehicle using Jump movement may only pivot once at the beginning of its movement but then ignores all terrain while moving.

If a Vehicle using Jump movement is on a Run Order it must land in Open Ground at the end of its move, if an Advance Order is used it may land in Rough Ground.

Units using Jump can be targeted by Ambush Fire as normal, but may usually only be subject to an Ambush Charge at the beginning or end of their move; i.e., they either begin or end their movement within 6" of an enemy unit on Ambush. The exception is if the Ambushing unit has the Flight special rule, in which case it may interrupt a unit moving using Jump at any point if it comes within 6".

A Jump Vehicle moving onto the table from Reserve using Run or Advance Orders can deploy directly to any point on the battlefield by dropping from above. The Jump Vehicle may not move any further in the same Order if it deploys in this way. The arrival point must be in Open Ground and arriving models may not be placed within 1" of friendly or enemy models.

Enemy units within 12" that have not already received an Order that turn can react by opening fire against the Jump Vehicle. For each unit reacting this way, the owning player takes an Order Die from the Dice Bag and instructs their unit to Fire (no Order Test is needed, even if the unit is Pinned). Calculate range from the Jump Vehicle’s arrival position, but no Line of Sight is required and Cover is ignored.

If the Jump Vehicle deployed using a Run Order the firers suffer an additional -1 penalty to their ‘to hit’ rolls.</description>
    </rule>
    <rule id="ce51-4023-0a7e-feb5" name="Large" publicationId="43a6-4c2e-2216-675b" page="104" hidden="false">
      <description>Some models such as the heavier types of Powered Armour and Automated Infantry are physically bulky. This means they take up additional space when occupying a Transport Vehicle. Each Large model occupies the equivalent of two spaces in a Transport instead of one. In a Close Assault against a Defended Obstacle, or an Occupied Building, the defenders cannot benefit from the Defensive Position bonus against Large models as they are deemed powerful enough to simply smash straight through such defences.</description>
    </rule>
    <rule id="1e0a-1c4e-3f64-d2de" name="Medic" publicationId="43a6-4c2e-2216-675b" page="95" hidden="false">
      <description>A Medic Team consists of a Field Medic and can include assistants such as orderlies and stretcher-bearers. If any friendly Infantry or Artillery unit within 6" of the Medic model (including the Medic unit itself) suffers damage from weapons without a Pen value, roll a D6 for each point of damage caused. On a 6, that damage is ignored and does not cause a casualty. Note that a Medic cannot be used against damage suffered in Close Quarters combat.

Medics may not be used to assist Rift units and models in Powered Armour against injuries; their equipment is too intrinsically volatile or their metabolism too altered for standard medicines to be able to help.</description>
    </rule>
    <rule id="faa8-556e-114a-4714" name="Medical Vehicle" publicationId="43a6-4c2e-2216-675b" page="129" hidden="false">
      <description>Wounded soldiers in proximity of a nearby ambulance have a chance of being treated by a medic from amongst its crew. All Infantry and Artillery units that are within 6" of a friendly Medical Vehicle count as being within 6" of a Medic (see page 95).</description>
    </rule>
    <rule id="e93a-f15a-044e-8cfc" name="Mode" publicationId="43a6-4c2e-2216-675b" page="83" hidden="false">
      <description>Mode weapons can select between different weapon profiles when the unit shoots and fights at Close Quarters. Each model can freely switch between their weapons profiles, for example firing with one profile when executing an Order, but switching to another when attacked in Close Quarters later in the turn. Note that individual models within a unit equipped with Mode weapons can select different profiles if desired.</description>
    </rule>
    <rule id="f8e8-a474-2ed4-52e3" name="Multi-legged" publicationId="43a6-4c2e-2216-675b" page="129" hidden="false">
      <description>Walkers with four or more legs are defined as Multi-legged, allowing them to Reverse at full, rather than half, speed.</description>
    </rule>
    <rule id="beb8-2e77-7634-705e" name="Open-topped" publicationId="43a6-4c2e-2216-675b" page="129" hidden="false">
      <description>Some Armoured Vehicles are Open-topped – meaning they have open turrets or open fighting compartments, as opposed to fully enclosed Vehicles such as Tanks. Open-topped Armoured Vehicles are more vulnerable to attacks that hit the Top Armour like HE fired indirectly, and are very susceptible to Close Quarters attack.

Open-topped Armoured Vehicles are Pinned by hits from weapons without a Pen value in the same way as Soft-skinned Vehicles and Infantry. If assaulted by Infantry, Open-topped Vehicles are destroyed automatically if the Vehicle is damaged. If hit against the Top Armour then add an additional +1 to the Damage Result roll to represent the effect of a shot falling into an Open-topped Vehicle.</description>
    </rule>
    <rule id="b7a8-22e9-6cb1-0a31" name="Recce" publicationId="43a6-4c2e-2216-675b" page="129" hidden="false">
      <description>Some light armoured Vehicles operate in a scouting, recon, or recce role (short for reconnaissance). When reversing, either voluntarily or because of a failed Order Test (with an enemy in its Front arc), a Recce Vehicle can reverse at its full Advance rate, rather than at half rate. Some Recce Vehicles, as noted in the Army Lists, can reverse at their Run rate if they are especially small and manoeuvrable.

Recce Vehicles that are shot at can make an Escape reaction, as long as they have not yet received an Order that turn (or are in Ambush). An Escape reaction is a normal move at Advance or Run speed. This move may be forwards or a reverse, but cannot be used to move closer to the attacker, unless doing so would give the unit Cover, or get it out of sight of the attacker. It cannot be used to Assault enemy units.

Once the Escape move is completed, take an Order Die from the Dice Bag and assign it to the Vehicle displaying Advance or Run as appropriate. Note that Vehicles escaping at Advance speed cannot fire any weapons.

The enemy’s shot is then resolved as normal. If the Recce Vehicle has moved out of range or Line of Sight then the enemy shot automatically misses.

When an enemy unit that is over 6" away declares an Assault against a Recce Vehicle that has not yet executed an Order that turn, the Vehicle may react either by firing against the assaulting unit, as normal, or with an Escape. If such an Escape reaction would take the Vehicle out of Assault range, the assaulting unit must simply move as fast as they can towards the assaulted Vehicle. If the Assault succeeds, it is resolved as normal (in this case, assaulting Infantry hit on 6s, even if the Reverse move was done at Run speed).

Recce Vehicles cannot react with an Escape if they are towing anything, or if the attack does not target the Vehicle directly. They are allowed to leave the table via an Escape move in scenarios that allow a unit to voluntarily leave the table.</description>
    </rule>
    <rule id="7e19-4a59-4f30-6e22" name="Reinforced Front Armour" publicationId="43a6-4c2e-2216-675b" page="130" hidden="false">
      <description>Some heavy frontal armour is particularly effective, and comparable to that equipped to much heavier Vehicle designs. Against all shots hitting the Front arc of a Vehicle with Reinforced Front Armour, count the Vehicle’s Damage Value as 1 higher than the value given in its Army List entry.</description>
    </rule>
    <rule id="0e99-cac0-5349-fef1" name="Rift Weapon" publicationId="43a6-4c2e-2216-675b" page="83" hidden="false">
      <description>Rift tech weapons all have a basic weapon profile that can always be used. However, a Rift weapon attack can be enhanced by exhausting one of the unit’s Active Rift Dice to trigger a special Rift ability, the specific ability for each weapon is indicated by the Special Rules column on the Weapons Chart. If the unit has a Surging Rift Die, some weapons can be ‘Overloaded’ for an even more potent effect. Note that the Rift die must be exhausted before any rolls to hit are made.

Rift weapons don’t rely on kinetic energy to penetrate a target’s armour, so their Pen is not modified by range.</description>
    </rule>
    <rule id="e21c-5de3-c552-17c8" name="Shaped Charge" publicationId="43a6-4c2e-2216-675b" page="85" hidden="false">
      <description>The warhead of these rocket-propelled grenades can take out any Tank it strikes head-on. These are very powerful weapons that don’t rely on velocity to penetrate armour, so their Pen is not modified by range.

Advanced lightweight armour incorporated into Powered Armour and Walkers has proved well able to absorb hits from Shaped Charge weapons with considerably less damage. Halve the Pen value (rounding up) of Shaped Charge weapons when rolling to damage Walkers and Powered Armour. Vehicles that have upgraded their Tracks to Legs do not benefit from this rule.</description>
    </rule>
    <rule id="0e85-bcae-67f3-0343" name="Shirkers" publicationId="43a6-4c2e-2216-675b" page="105" hidden="false">
      <description>Not all those herded to the front and handed a weapon are willing participants. Some troops might be conscripted from occupied territories, criminals, or captives – reluctant or inept fighters looking to desert at the first opportunity. Others can be civilian volunteers lacking any training and unprepared for the terrors of the battlefield.

Shirkers always count Pin Markers as double for Order Tests, Morale Checks, Routing, and so on (e.g. one Pin Marker is a -2 penalty, two is – 4, etc.). In addition, they must always take an Order Test when given an Order, even when they are not Pinned.</description>
    </rule>
    <rule id="7310-1319-b342-0b13" name="Shockwave" publicationId="43a6-4c2e-2216-675b" page="84" hidden="false">
      <description>When executing a Fire or Advance Order (including when resolving an Ambush) a unit with Shockwave weaponry can opt to exhaust a Rift Die to generate a Shockwave.

During a Shockwave event, the weapon will combine its shots to generate a blast effect. Roll to hit as normal, then count up the number of shots that hit. The number of hits scored is the HE equivalent of the weapon. For example, a Zvukovoy Proeyektor has 4 shots. If it employed a Shockwave event and then rolled three hits, it would generate a 3" HE explosion. Place the relevant template over the target unit and calculate the number of hits for the number of models covered.

Shockwave attacks ignore Cover Saves. The Pen of a Shockwave attack is equivalent to the HE template size. Units that are hit by a Shockwave suffer Pin Markers equivalent to the HE effect generated. For example, the 3" Shockwave above has +3 Penetration and inflicts D3 Pin Markers.

Overload. A Shockwave weapon Overloaded by exhausting a Surging Rift Die gains re-rolls to hit with its shots, but the firing unit suffers D3 Pin Markers after it has executed its Order.</description>
    </rule>
    <rule id="e482-958f-9080-80d7" name="Single-Crew Walker" publicationId="43a6-4c2e-2216-675b" page="130" hidden="false">
      <description>Some early light walker designs carried only a single crew member. While this posed less direct obstacles than in a tank, later walker designs have tended to include additional crew to assist with tracking multiple threats at once. Single-crew Walkers are limited to picking a single enemy unit as a target when they fire, although they can fire at it with as many weapons that can be brought to bear.</description>
    </rule>
    <rule id="efc7-2794-7d5b-35b8" name="Slow" publicationId="43a6-4c2e-2216-675b" page="130" hidden="false">
      <description>Some heavily armoured Vehicles, like Commonwealth infantry tanks and Super-heavy Walkers, are designed to simply keep pace with accompanying Infantry. A Vehicle that is designated as Slow has a basic move rate of 6" on an Advance Order, and 12" on a Run Order.</description>
    </rule>
    <rule id="ee52-9550-9f49-b6b8" name="Sniper" publicationId="43a6-4c2e-2216-675b" page="105" hidden="false">
      <description>The leader of this unit is equipped with a Sniper Rifle with a high-power telescopic sight. These units often include a second soldier, in which case the Sniper Rifle has the Team Weapon special rule. This means that if the Leader is killed, the second soldier can fire the Sniper Rifle, with the usual -1 penalty to hit (as well as the -1 penalty to Morale due to the loss of the Leader).

Unlike other units with the Team Weapon special rule, all members of a Sniper Team can fire any weapon they are carrying in any turn when the Sniper is not using their scope, and in an Assault they can use beneficial rules, like those from Assault weapons, improved Pen, etc. When a Sniper shoots using a Fire Order (including from an Ambush), the player can decide it uses the Rifle’s scope, in which case the following special rules apply:

• The Rifle’s range changes to 36". However, if the target is within 12" the shot misses automatically. The shot benefits from an additional +1 modifier to hit.

• A +1 Penetration modifier also applies on damage rolls against Infantry and Artillery units. No Cover Saves are allowed.

• If the Sniper successfully rolls to hit and damage, the firing player may pick the Squad Leader in the target unit as a casualty. This includes NCOs, Leaders of Weapon Teams and Artillery units, Officers, Medics, Forward Observers, and so on. Otherwise, the owning player picks the casualty, as normal.</description>
    </rule>
    <rule id="67ff-40e0-96ca-120a" name="Stubborn" publicationId="43a6-4c2e-2216-675b" page="106" hidden="false">
      <description>Stubborn troops don’t give in easily! If forced to take a Morale Check, they ignore negative Morale modifiers from Pin Markers. Remember that Order Tests are not Morale Checks, and are therefore modified as normal.</description>
    </rule>
    <rule id="8d2c-3a4d-6162-f126" name="Tank Hunters" publicationId="43a6-4c2e-2216-675b" page="106" hidden="false">
      <description>Tank Hunter units are equipped with specialised close quarters anti-tank weaponry. This includes anti-tank grenades, magnetic mines, satchel charges, lunge bombs, Molotov cocktails, and the like. If a Tank Hunters unit wins an Assault and scores damage against an Armoured Vehicle, determine the damage results as for weapons with a Pen value of +1 or more (rather than automatically rolling on the Superficial Damage Results Table). In addition, these troops don’t suffer from the Tank Fear rule when assaulting fully enclosed Armoured Vehicles.</description>
    </rule>
    <rule id="6acf-3b99-19a3-b6b8" name="Team Weapon" publicationId="43a6-4c2e-2216-675b" page="85" hidden="false">
      <description>This special rule (often shortened to just ‘Team’) indicates that the weapon requires two or more soldiers to shoot at full effect. There are three types of Team Weapons – Support Team Weapons (which form an infantry unit of their own, such as a Medium Machine Gun Team or a Bazooka Team); squad-based Team Weapons (Team Weapons embedded inside Infantry Squads, like an LMG); and Artillery Weapons.

Note that Artillery weapons are covered in their own section on page 107.

Support Team Weapons Support Team Weapons normally have a crew of two, three, or more members, comprising one model to fire the weapon and a number of loaders to help operate it, move it about, carry ammunition, and act as lookouts. One model should be designated as the Team leader. If the leader is removed as a casualty, the Team suffers -1 Morale Value, as already described on page 55.

All the crew members are fully occupied carrying equipment, serving the weapon, or keeping watch; thus they all count as Unarmed (they may still fight in Close Quarters).

A Team Weapon shoots at full effectiveness so long as there are at least two models to serve it. A minimum of two crew is always needed to fire at full effect.

If only one model remains to serve a Team Weapon, then the weapon can still be fired but suffers a -1 ‘to hit’ penalty.

Squad-Based Team Weapons The most common Team Weapon carried by the typical Infantry Squad is the Light Machine Gun. If a Team Weapon is included in an Infantry Squad, then one of the other models in the squad becomes its Loader, for example, a Bren Gun team of Firer and Loader.

When the Team Weapon is fired, the Loader cannot use their own personal weapon – they are too busy crewing the Team Weapon.

If the Loader is killed, or, for any reason is not within an inch of the Firer, the weapon suffers a -1 ‘to hit’ penalty.</description>
    </rule>
    <rule id="fba7-4921-e3c4-9147" name="Tesla Arc (X)" publicationId="43a6-4c2e-2216-675b" page="84" hidden="false">
      <description>When executing a Fire or Advance Order (including when resolving an Ambush) a unit with Tesla Arc weapons can opt to exhaust a Rift Die to generate (X) number of Tesla Arcs. Each Tesla Arc acts as an additional shot made by the weapon. For example, an M17 Tesla Cannon is Shots 1 and Tesla Arc (3), so when employing the Tesla Arc it becomes Shots 4.

When employing the Tesla Arc, Tesla weapons gain +1 to hit against Vehicles, and ignore Cover Saves.

If the target unit consists of a single model, all hits from Tesla Arc weapons fired from a single source are combined into a single hit with a total Penetration Bonus equal to the combined Pen value of all the hits. For example, a unit of six US Heavy Infantry using their Heavy Tesla Rifles in Charge Mode (Shots 1, +1 Pen, Tesla Arc 1) employing the Tesla Arc would get twelve shots, and if all twelve shots hit a single target it would be resolved as a single hit with +12 Pen.

Overload. A Tesla Arc can be Overloaded by exhausting a Surging Rift Die to create double the normal number of Tesla Arcs, but the firing unit suffers D6-2 Tesla Arc hits from its own weapon(s) after the attack has been resolved. Vehicles use their own Top Armour Value during an Overload.</description>
    </rule>
    <rule id="f895-36c5-0d26-f7cf" name="Tough Fighters" publicationId="43a6-4c2e-2216-675b" page="106" hidden="false">
      <description>Some troops excel at close quarters fighting; whether because of special selection or training, like commando units, potent close quarters weapons like SMGs, or sheer temperament. When Tough Fighters are fighting at Close Quarters against Infantry or Artillery units they roll 1 additional die when rolling for damage.</description>
    </rule>
    <rule id="d2ae-bdf9-aab6-420b" name="Turn on the Spot" publicationId="43a6-4c2e-2216-675b" page="130" hidden="false">
      <description>These Vehicles are so small and agile that they can Turn on the Spot, enabling them to reverse at full speed when executing a Run Order, and finish the move facing in the direction of travel.</description>
    </rule>
    <rule id="6065-ebfa-523f-e3cb" name="Two-Legged" publicationId="43a6-4c2e-2216-675b" page="130" hidden="false">
      <description>Two-legged Walkers are capable of pivoting up to two times instead of only once when moving forwards at Run speed.</description>
    </rule>
    <rule id="3f30-6423-b296-abf5" name="Wide Formation" publicationId="43a6-4c2e-2216-675b" page="106" hidden="false">
      <description>Units with the Wide Formation special rule can spread out more than usual by having up to 2" between models in the unit.</description>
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
    <profile id="2321-e872-ffff-e0c8" name="Medium Radium Cannon" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">30"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">1</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+5</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Team, Fixed, Anti-tank Gun, HE (1"), Rift Weapon; Corrosive D3</characteristic>
      </characteristics>
    </profile>
    <profile id="e057-b1bc-dd38-9e66" name="Zvukovoy Avtomat (Vehicle)" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">12"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">3</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault, Rift Weapon; Shockwave</characteristic>
      </characteristics>
    </profile>
    <profile id="53bc-ba42-a903-9f66" name="Energy Projections" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">6"</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">3</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+3</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Assault, Rift Weapon</characteristic>
      </characteristics>
    </profile>
    <profile id="c76a-de0b-ff6d-b795" name="Combat Blade" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">Close Quarters</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">–</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Close Quarters only</characteristic>
      </characteristics>
    </profile>
    <profile id="43f4-b679-e931-4b88" name="Teeth and Claws" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">Close Quarters</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">–</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+2</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Close Quarters only</characteristic>
      </characteristics>
    </profile>
    <profile id="8f03-806f-c84d-08ca" name="Teeth" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">Close Quarters</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">–</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Close Quarters only</characteristic>
      </characteristics>
    </profile>
    <profile id="a740-a323-33c0-1fc7" name="Talons" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">Close Quarters</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">–</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Close Quarters only</characteristic>
      </characteristics>
    </profile>
    <profile id="04fa-f165-c682-d2b0" name="Medical Implements" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">Close Quarters</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">–</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Close Quarters only</characteristic>
      </characteristics>
    </profile>
    <profile id="ea9c-0775-2ced-e205" name="Various Close Combat Weapons" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">Close Quarters</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">–</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">+1</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Close Quarters only</characteristic>
      </characteristics>
    </profile>
    <profile id="5387-ee30-a1cd-490f" name="Fists" hidden="false" typeId="5182-ad03-a642-e639" typeName="Weapon">
      <characteristics>
        <characteristic name="Range" typeId="c603-cda3-fb20-d6b7">Close Quarters</characteristic>
        <characteristic name="Shots" typeId="94ac-f019-a547-1544">–</characteristic>
        <characteristic name="Pen" typeId="1020-3de2-80be-aa6f">–</characteristic>
        <characteristic name="Special Rules" typeId="108a-d95b-bfc8-077c">Close Quarters only; no Pen bonus</characteristic>
      </characteristics>
    </profile>
  </sharedProfiles>
</gameSystem>
