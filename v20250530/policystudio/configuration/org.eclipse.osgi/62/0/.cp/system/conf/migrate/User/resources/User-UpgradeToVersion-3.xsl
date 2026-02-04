<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <template match="comment()|processing-instruction()"><copy /></template>
  <template match="@*|node()"><copy><apply-templates select="@*|node()" /></copy></template>

  <!-- Remove privilege fields -->
  <template match="/es:entityStoreData/es:entityType[@name='User']/es:field[@name='privilege']"/>
  <template match="/es:entityStoreData/es:entity[@type='User']/es:fval[@name='privilege']"/>

  <!-- Remove ReportingTemplate components -->
  <template match="/es:entityStoreData/es:entityType[@name='User']/es:componentType[@name='ReportingTemplate']"/>

  <!-- Remove ReportingOptions components -->
  <template match="/es:entityStoreData/es:entityType[@name='User']/es:componentType[@name='ReportingOptions']"/>
  
  <!-- Remove ReportParameter components -->
  <template match="/es:entityStoreData/es:entityType[@name='User']/es:componentType[@name='ReportParameter']"/>
  
  <!-- Replace UserAttribute components with IdentityAttribute components -->
  <template match="/es:entityStoreData/es:entity[@type='UserAttribute']">
    <copy>
      <for-each select="@*">
        <choose>
          <when test="name(.) = 'type'">
            <attribute name="type">
              <value-of select="'IdentityAttribute'"/>
            </attribute>
          </when>
          <otherwise>
            <copy />
          </otherwise>
        </choose>
      </for-each>
      <apply-templates/>
    </copy>
  </template>
  
  <!-- UserAttributeWithNamespace extends IdentityAttribute -->
  <template match="/es:entityStoreData/es:entityType[@name='UserAttributeWithNamespace']">
    <copy>
      <for-each select="@*">
        <choose>
          <when test="name(.) = 'extends'">
            <attribute name="extends">
              <value-of select="'IdentityAttribute'"/>
            </attribute>
          </when>
          <otherwise>
            <copy />
          </otherwise>
        </choose>
      </for-each>
      <apply-templates/>
    </copy>
  </template>

  <template match="/es:entityStoreData/es:entity[@type='UserAttribute']/es:fval[@name='attributeName']">
    <copy>
      <attribute name="name">
        <value-of select="'name'"/>
      </attribute>
      <apply-templates select="node()"/>
    </copy>
  </template>

  <template match="/es:entityStoreData/es:entity[@type='UserAttribute']/es:fval[@name='attributeValue']">
    <copy>
      <attribute name="name">
        <value-of select="'value'"/>
      </attribute>
      <apply-templates select="node()"/>
    </copy>
  </template>
  
  <template match="/es:entityStoreData/es:entity[@type='UserAttributeWithNamespace']/es:fval[@name='attributeName']">
    <copy>
      <attribute name="name">
        <value-of select="'name'"/>
      </attribute>
      <apply-templates select="node()"/>
    </copy>
  </template>

  <template match="/es:entityStoreData/es:entity[@type='UserAttributeWithNamespace']/es:fval[@name='attributeValue']">
    <copy>
      <attribute name="name">
        <value-of select="'value'"/>
      </attribute>
      <apply-templates select="node()"/>
    </copy>
  </template>
  
  <!-- User's now inherit from Identity -->
  <template match="/es:entityStoreData/es:entityType[@name='User']">
    <copy>
      <for-each select="@*">
        <choose>
          <when test="name(.) = 'extends'">
            <attribute name="extends">
              <value-of select="'Identity'"/>
            </attribute>
          </when>
          <otherwise>
            <copy />
          </otherwise>
        </choose>
      </for-each>
      <apply-templates/>
    </copy>
  </template>
  
  <!-- Remove name field from User, as Identity has a name field -->
  <template match="/es:entityStoreData/es:entityType[@name='User']/es:field[@name='name']"/>
  
  <!-- User doesnt need UserAttribute no more, as Identity contains IdentityAttribute -->
  <template match="/es:entityStoreData/es:entityType[@name='User']/es:componentType[@name='UserAttribute']"/>

  <!-- Remove UserAttribute type -->
  <template match="/es:entityStoreData/es:entityType[@name='UserAttribute']"/>

</stylesheet>
