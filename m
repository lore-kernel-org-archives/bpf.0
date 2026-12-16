Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419662;
	b=bO2a3bywsKOAsjT3d4o1sOIKfHxJlgIacTS0ZryTF9eck3zzPN4O4GsOgSS/nnW05wn9
	 GDWPzW0Txuo9lkW41cQQMYHk8zaeYS/TNDbPVoUPu9F0MhV5jBqmYest8T158n+MF1xx2
	 mZRs7jTzLLPyh5C+tdX2WJcWK0T0qAYXWeC15bkrICpChgx1u44hDDm5j+jPmRt1aeWWo
	 sbYgqHDpF4zxy/sCvxVwwCY8h1EuRxtyfu7NVkgTZpRho8rZPlOc+0GFkLGgdo+8iwqcO
	 wEVvdLRhn9HkLi+vPJQ/vwdskopdZ0uGr+gNMeEHGseG/EwMUmwuVzck6v3u1uPu0wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419662;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=z5C/RCiPuCz7DGPE5zjdxUWFcCvxGZvK5xZwwVMolYU=;
	b=Uv/libTavJKyAuqiVVKcBKYtf8MwaxebSwn2iG9HOeebQqcBrzjiCNAc9WD2LkXsrRwO
	 Eplk0UVQ6jpFQrHtCGDrw+TIsuZbNANutQrezyomQfZ5az74k0Wk7/tn69BbjUu16kIT1
	 tMIkWRXGEK+nwKyhPQwhKkMNSvgXf92r7TrlcW+xoOmKBvomaBuoY/nPS2/Zp01Hj4CIh
	 zfh4xfnQBOEvg7weK1dToBd/CwvSFby4cU4gpI5AQLsiEIHuT11XiN4zJyUKty3750f9B
	 j19DMZEauUQO3z4ZZNlnLMojgA4VQi+4TwAfuoNoM4N125b/tJ70kfXFrVqH2InmOrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TIZChyy7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0D2606A31D;
	Wed, 16 Dec 2026 11:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TIZChyy7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797419662; x=1828955662;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=z5C/RCiPuCz7DGPE5zjdxUWFcCvxGZvK5xZwwVMolYU=;
  b=TIZChyy7BLrDqpC+ezYgImFBlhn4WuUCFKu1BRzXVdiPBBM2z1btpTma
   FpufLyGRnvQlK2Kw5mSR0fmy1IbG5So0+DUSJmZVqzXoCO7DJXGQ1kabE
   qutvliXDt5vd5ChfBgHlysNuc0hGaDp6gTOGAYntgFjplrTcTeRzPSvLw
   QBXkdzRPF7Ai+RFcQIx5puiIb8H9Cb2WYCjIcpuCVFCAPNZAp/eaR3ArD
   pgsis+sESCDVb8hAqNDSMXAtwBGDET7AYHg4uzM5GLpevR6E7EkqMoSf6
   rlZNM45qb+SI/tpDL2ncASZr6s8AH8iU4t/YoBtfKQsuu2FiRb74u35p+
   g==;
X-CSE-ConnectionGUID: lKLWjPRCQZemZHrD2nmtDQ==
X-CSE-MsgGUID: UuZBN+dcQ4mFW5i3o4F+/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6503491"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6503491"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:14:21 -0800
X-CSE-ConnectionGUID: iLOFMzoBQkSh+Un9Y6da8w==
X-CSE-MsgGUID: iEP1CFhPTu+7W2wRHISV3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17812977"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:14:20 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:14:19 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:14:19 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.40)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:14:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PrbTTPy4Im60y6Wp3eeS+oT0wjD+oEz/vMvh3qyBcT1hiTAxm1E5bl9pesM0uS3JHqPzGrf5K4+aK0CEeGuH4PJv9H2abhPKowtn5BxBj1wEvISNE+zkevtGIRbf2gdEDrotkAYFiSgkxv50zuQWmbbffanMzSx5igGHYBCjpWnQ0467nqk6Mq62lsxlGFwGak6W0kG1mlkIY8OCXsBMEFxzqGsgUYLk9syIiQJiqJDfFXKez6lV9vys3Ku7OUdugVz8yTv/VSgRYm3KHj84ppNfTwqu06zC2cDBCEPGZBERUZ625lLSJKnBVApJPkLzd5D7XW9fbpGfeVLVbG7QTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z5C/RCiPuCz7DGPE5zjdxUWFcCvxGZvK5xZwwVMolYU=;
 b=TWgjfnBdQsSL3mZchiuhoM3sXskJX4ifqY5enzBAui0f2TrNhXHwYIqgAgk8gZFTjVrXge+6z14RKX1kJ9gZftrhdAtpp0mRm+O9ynG7yGUKojy+AzYgsF9dzi+AqNYLMhZaJwTn6p2Y7W9v+ez9Ypp55ToFvi+b4eS4y7Py15H0WM0Om13fkD8YXISWKAnw8QFYwS5jO4m2OJOgEUaqIk0OYKVhGO7Z9KcINnBQ+bSigPdmHkTzWASowHktF+duGzPeXcQcHY13pyPlhdPkSddr5959bRrWaXjBcUiXWZjnXNezQs0+dvtPiS0BlYX4qLTHsU4tP9RqHEr5gWGueQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH7PR11MB5793.namprd11.prod.outlook.com (2603:10b6:510:13a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Wed, 16 Dec
 2026 11:14:09 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 11:14:09 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Antonio Quartulli <antonio@mandelbit.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Janis Edvarts
 Lacis" <janislacis06@gmail.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
	<sdf@fomichev.me>, Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, "Kurt
 Kanzenbach" <kurt@linutronix.de>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, Heiner Kallweit <hkallweit1@gmail.com>, "Joe
 Damato" <joe@dama.to>, "Rafael J. Wysocki" <rafael@kernel.org>, Sven Auhagen
	<sven.auhagen@voleatech.de>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v9 6/6] igb: only allow runtime PM if the device can
 wake up
Thread-Topic: [PATCH net v9 6/6] igb: only allow runtime PM if the device can
 wake up
Thread-Index: AQHdjUfwENSAd28nNEOOxogYc69hV7dfgPsg
Date: Wed, 16 Dec 2026 11:14:08 +0000
Message-ID: <PH0PR11MB5902B4E2F36C75837F8F4064F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-7-antonio@mandelbit.com>
In-Reply-To: <20261216102346.2580138-7-antonio@mandelbit.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH7PR11MB5793:EE_
x-ms-office365-filtering-correlation-id: 2c80d13c-089e-4399-b770-08df5b65b4c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|4143699003|56012099006|11063799006|38070700021|22082099003|18002099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: ZIuQdbY2GdT6oZYQxm9R58QlyLg5MWLjjymezC4qyuqA+LoTa5tBhMoag3q+8c4AS+MSttY/pnhUnbZdSWl8niLExSVGcXHtiKWCw/A5WxVMrbhl0Vv5kla9QS6pGuRjOQpRXMcfTAtg0y2MZIBRW+Hg+pPwCtsXNN3Jy/4hS5Mi+0UIYJcGYRwyeFZpoeZ0M/dymTQiH7xt3o41nnADjaQ3T+crrTS03c92UpMrz1CzMGc41Qp3O7cLqX42MBbrpU5DUIW29xkGJLCs0YVPcYOz2WvKa2Hmoq7ONM7QfrLagwz2SSB364Sq+PcvvYsUvQOZTm6gr/E6ofzuOdZHL/qxmVlZTkM/OyP8PjO0zvLqVnQu2cr4hNdsOgT4ehTRdnQwsuehBw6VMfeCuyZkzlhQgKEJE8a70I3AnrzyKL2W+OQaULbaPwelvrH22yDPRIBhT7bPYrNHXgFEdTnBc81x7kNcy0PiGyEwwaFUOQfdT4ehcc1J39oJebs7e5YzVs5g/AhbEZ9DXtc3Rapx0Ht2Y6nzxls3rFUDM1ZleBrV5qWcd2MPENWI3mKRimpYQwU82H3GYKlVGrKKIxDlEkxX7DxENL5DU1f6M/nwqTFKwbdWyGii70GhLahtjt9qSd0rylyTcbn0HStYRLti+tacDymmwc0tUukBNMwhLCI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Z5o/5pdU1R8mBpH7hDLGW5Bk9bQdO5u/i/jRG77dhh1EiJ3RTocvguDvUNn6?=
 =?us-ascii?Q?gKJ3UxynxyOhq1MY9RRnFrtYnANQ0CCPcelWrwGnFx5JVpuXn0DVKXFbNqeW?=
 =?us-ascii?Q?WlEQYeEdEqDNHKi2qx/IBop6Xxguw9B0S4WEi3U9yEStUpYmMjxkQriecNFu?=
 =?us-ascii?Q?wClaWs+i0V3j7O7XcivE9CwpmS9c2Y5O7cyXWIsYouAdJKD4dG/ywuUb+E7J?=
 =?us-ascii?Q?TOgkFXPnD0Z6Fjh1eVxbB7Xy156o9kiRtChNAzqLSEZ70Q6zHqFZOCG4qpht?=
 =?us-ascii?Q?n5wiftbhF9PPwpKk8MqPzkZDwLLDVq03KK5zX0dPi28sMrGuR1rZ2ftk+wt5?=
 =?us-ascii?Q?bt3K19x18xxuTaMqr3dqf/BnfYPOX39yO9pRCo3bXanI4t16CfKhhN49VsnY?=
 =?us-ascii?Q?ktdNeeU8ytvk4cGIRDISEy4/pCLN8Ag3Y85P53PKZrDKhC6iscE/lEbx9KVw?=
 =?us-ascii?Q?GoaaTQCyzFQ+/LOFVvJRyWDUD5EN8bsP3w1uereyKaC+yTm2WPfkZxAHoUcz?=
 =?us-ascii?Q?yTaz9VopQSyYHotrfS0xkGiv5WKD2A4UjImLF7FqbV2J+qIar6RgYAO29wBz?=
 =?us-ascii?Q?i7LZ5Jnd2bt0CGAJi6M8ssBjvu+epMckAhnYwqjDzM84BaFh6hGfB+SqsJ3Z?=
 =?us-ascii?Q?IaibzvJ2agGz16bVn5j7HtltYsxXi8HhjRyvptqvE5ewroOjprif55NNKf3r?=
 =?us-ascii?Q?+qmRRFlNpiDCeYTi7I0NZihyUAOUJKCKfPsXxwsUXOR/uWiWYePlG96N9Q+x?=
 =?us-ascii?Q?Ei3wcfoTPX8IYj1450k0Dj1uerxxFu7t9W9f+sZHvG2W7o6wVXvhrbSOCbAe?=
 =?us-ascii?Q?uUy5lJCwAl/963+Q2xGXni96OohEcHLULhXfq2N8brh1AyZ5TNYf3jXsmWAs?=
 =?us-ascii?Q?vD958pq7cnlUoZy7whls8kaYDow4CrUE1BWi2SBkIJW//QcDe2aCUC4f4Oup?=
 =?us-ascii?Q?Ahi097Bm2bVZcQL4I9xOPv5+VeUHnPJFKVjrUpLkj52zFFaAySmhGBT8kHFe?=
 =?us-ascii?Q?YTve+mV2ere0q4+yuwwmzHgnHSeOwYHlUpdwUDOVqNFHHKKDDhTZ3l5/SvFk?=
 =?us-ascii?Q?7PxJDO3BzAm2aD1b6ujzzhCorr/6Lw5wkCdPBzR43aDZ3vM2nCrgqB2jC3Yt?=
 =?us-ascii?Q?Bhhhd1tv8US8NtytKz6bx0HPRuY/erwyrWfEc3alH/xVd0DjoeKTSOgD3QFZ?=
 =?us-ascii?Q?3sxUXoS41jnLPVkZ1t3eFmEa4ddoa2FwhK+akfXveLQyuOketC76G2Y0MaIT?=
 =?us-ascii?Q?dVw4+OgZjxcbzbzNit/8wGjV998x9AkffsrPeLWafQNA9DKbcq+3tHLXTUAR?=
 =?us-ascii?Q?8tHBDq/DmhWtTmxMU6pBf7cgd0sO+yvcnfL6iL3ofvMvIWS29I4g8v9bNPks?=
 =?us-ascii?Q?DdgJAYo/ef6Pxz7eIFu7/FWbRtrY01EmC3NH0Vi5HvD2CMQQrM9VyAe+tvUI?=
 =?us-ascii?Q?VwumLnLv/Fa/BI4s7HAK7UXrKVJV/TXpkiOwjBxn5o4+xhUhJZHVIR0si7AO?=
 =?us-ascii?Q?0jmRkJTafT0Cq/m4lfNU5qeVB1mDZLGPVxqv0BXcB29W+omECyHV4lcCzkcM?=
 =?us-ascii?Q?gpLs5bxYtHcggyrSZtpUQ9cw47hoSmqFg2lHeYaZHgUn1W1gHO7P0GWMDMC7?=
 =?us-ascii?Q?GjQCEy5HH2tv3o6qjevR00eI+5/9nLPkjkJEtctNlD7asDw7CQLob7hK1ocy?=
 =?us-ascii?Q?VLj//ZK2AQ49+FxJ7z64KRnY/o+fGmqI0s/7ytQWJrV4lI3QTU78X/xSuX9t?=
 =?us-ascii?Q?yD9wxnqVkg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Yh3hbHjbXwF+3IYUGFlGxde05B5ldZtdLpyBmkz6Bzv1E8ocmgKXAnbkTLVuI14DF98eKHhQ5OKkEXccnaGIr85/JNA8IGZTwJN3XDnuIU6GHjpv6rtvdkx2Q+JttTKaE8E/mFLGg0YdhkFxtECNxSZoP9xT4I94ULy+FyUkyFR5iQUfo9z6zA48QW15LkSWEXBPK42BHlmdX14soDGz2d6nhsY81+IXW/4a8tuvBrd7YU2dz0/DJNiTv79SI1zan3UXLm4J8XQ4VaOMHJ78P1KChQDTEBXSRd3lTVAFFY8U+GyCv45PNbcippYQlN9dEXmgvkVxtGaJvQHcC7iNTw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c80d13c-089e-4399-b770-08df5b65b4c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 11:14:08.9103
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 38KGcZ/4aqWHOVyThBSQWm+ofjrqqruEPyzA9bduIWXvtzDhL0O9argvgXGjDnhPHzQWVV/Yw3ZSj6L+LWdV5GrOoJ5kon5vzIs/mwLLjCg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5793
X-OriginatorOrg: intel.com

From: Antonio Quartulli <antonio@mandelbit.com>=20
Sent: Wednesday, December 16, 2026 11:24 AM

>igb lets the device be runtime suspended even if it can't signal a
>wake-up from D3. Such a device doesn't notice the link coming back, so
>the port stays down until it is resumed from user space.
>
>Only schedule a runtime suspend if pci_dev_run_wake() is true. Devices
>that can't wake up no longer runtime suspend, even with power/control
>set to auto. Checking it when scheduling the suspend, rather than at
>probe and remove as e1000e and r8169 do, keeps the runtime PM usage
>count balanced if the result changes while the driver is bound. Check
>it again when suspending, as it can change after the suspend was
>scheduled, e.g. through d3cold_allowed.
>
>Tested with the 82576 emulated by QEMU.
>
>Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
>Cc: stable@vger.kernel.org
>Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=3D13562
>Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
>---
>v9: check pci_dev_run_wake() again when suspending, as it can change
>meanwhile (Sashiko); comments; dropped Janis's Reviewed-by, as the patch
>changed
>v8: no changes
>v7: mention the wake-up condition in two comments (Sashiko)
>v6: no changes
>v5: check pci_dev_run_wake() when scheduling the suspend rather than
>at probe and remove, which keeps the usage count balanced (Sashiko)
>v4: no changes
>v3: no changes
>v2: no code changes; mention the tested hardware
>
>Note: igc has the same issue: igc_probe() also allows runtime PM
>regardless of pci_dev_run_wake().

Hi Antonio
thanks for the patch

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
