Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797424107;
	b=Kjvy8ceXvaHKrpABRc/usJh1CASk/NmeGBUh9BIth2gah/rHnudzdOnlId4S3Gqm/ZZM
	 Oopf2Yw9vsfX1ehArSW+gd5VApgqR/rRoFEyzfHYYlVVGuV3Aa3IhR2GWNE7fpGdhnSj+
	 6llkBAXk2PilKgAZQJeA98xEAt7iaeANMBQckJE/I3jSXOLTLP6BdrPncaaPky4fA/Dpy
	 5uwj59aX22C7rnt3w5AVAYSil7fptDud9Nn/ep0p53MW27e+1A6VYC9L/io6CeiGVbNrH
	 JEWXGpLLVNwB+wMmRGuH2RZ69jYsYfQR9d0zVU4Uu7Ixa4xQHvfMDL0vVEwlshEYAtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424107;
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
	bh=Ds410kLpEcR+A6clBKEKapG9+tFBC/CUIt2YXWuBBvY=;
	b=ZuccKjI8gdgxBGe6csr2cI/q2m6S96Ca3mwPVjhAhcBGzlBamMjN8JCNX094DDxEkcP4
	 EKErrKl9fbpp6Yh5r6La6KzKUC4h2LRwvgoVV/P4bXhDGfGtDUeLaq+//IybuE9RyT2sA
	 l2XK+k/94sLOI14suljqG2MNYl2BIN6UR8hnmkywgZAk+cVB81kaRGPnYuXle7IZvFqTm
	 NR+KJW1MpOYg83nEXQfUtUFD+1wchHBwg6x/7dohAI2uwSKdBTdjLPMSZ50svtrqI3Ymp
	 16t3H1lk5v/dSXDMKUHbZkDyo8HeGE5997sAmjL40aHX2unOEJrpDq1ESRWJszAKRGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aoqmzSsg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B945B606A31D;
	Wed, 16 Dec 2026 12:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B945B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aoqmzSsg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797424106; x=1828960106;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Ds410kLpEcR+A6clBKEKapG9+tFBC/CUIt2YXWuBBvY=;
  b=aoqmzSsgmLD1w5MFeGxxf1slqKsh1pwrJRKKN7fsdNSJLP26z0571wBL
   o/xttDbkA9D/N3gpQvqkraJx9p+HZ2KFkkqWlb69PTP8TtONYttITN856
   +ahNk8hbQJKBnvP4y3SW7qq8NDlA+cVAliBE5ePJfzMA/JZcaJ5vFzyeV
   c11yCHtHqg1++/ycOFlPJL/HptYqBwnw+gkygmuGsqTFG4G4ppb2QmdPz
   B/dbpd6Lj55R8GfgpbKa3PGbPEoIZSwkSRt877xbw5mt+L6LYMR9VD0It
   joQoDz3A3b6Rcamu5yuxFcEUcm3dlzTux5PaCxwgA4pa4+hcIPrO8foxy
   A==;
X-CSE-ConnectionGUID: +gWMsUKSQE23d/OQVqCRYw==
X-CSE-MsgGUID: 6Rb5he3SSV2dN8CK3S0k2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6509566"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6509566"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:28:16 -0800
X-CSE-ConnectionGUID: GIkTNperRM2b6+9PnMgxrQ==
X-CSE-MsgGUID: OZxuRW1XRzusqFmbSfEBVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17491093"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:28:15 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:28:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:28:14 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.5) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:28:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HhFqkwtxm3Me9ZnxbO+09VUN4cqgjdf0B+Ev42bOGEuWtt9U72e1/cLeCbDkT6lf9b9zviEJ8YtuqUX5DCMnErWTbVLiynGoSCUKm9OwkYjTbYv/wSlg885w2me6ZX7QfxyZ4wgf8f1CMCgrZ8Q6Z98uImtIO62Zexm0RakUVu+cD6H56qKDP1VDg362nVqNU/E7bkBLPONB2crmag8qJR71vGNOBfh7uAsVclek0jouT1FYMidDRb3ETwr5GIowmt3XUtocgLpOFGycEikWHTD0wV8SYO/cCHImnGgK5uB0QB+eZ/MJdPeTE6wM00pqNcQz6UoItgW25hVfkXRqgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ds410kLpEcR+A6clBKEKapG9+tFBC/CUIt2YXWuBBvY=;
 b=J3YnfgUT5uxnyd5jwCgPAOtJdQS0EjPIsZ0M9SJVsa/z0Ejxdf3hwo/HGw2Nz79T/RlIR7fw9c4WP/stBsZoMV/OV3hyGeRJDTa7nV3W6HGLIgg8pkQben1CHMzpNYLVXu5fyuADzbNP+/hl9sd2NYkiVXwRrnblFALsDKf8IqZ59oGUJkjEsfBSBFslLobKMN3Mi6AqEaGYHP/DNV5HcYmSYXjNRz6K3xGuqXEd5mKcVo+bCKvjvsummLi42gBEHnJURF/zJa61Gj76jrtLR+AXqb+iKLL+jYumCmwICEAsqZz1yHaQCXf6n/U7kPlZEwNWyftodgyA6myUFOaYcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by DS0PR11MB7901.namprd11.prod.outlook.com (2603:10b6:8:f4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 12:27:59 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 12:27:59 +0000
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
Subject: RE: [PATCH net v9 5/6] igb: keep the stack's Rx queues that still
 have an XSK pool
Thread-Topic: [PATCH net v9 5/6] igb: keep the stack's Rx queues that still
 have an XSK pool
Thread-Index: AQHdjUffjByFuqXlukOeB5JO6cmVP7dflaAQ
Date: Wed, 16 Dec 2026 12:27:59 +0000
Message-ID: <PH0PR11MB5902D8EE445E7180EC24F684F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-6-antonio@mandelbit.com>
In-Reply-To: <20261216102346.2580138-6-antonio@mandelbit.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|DS0PR11MB7901:EE_
x-ms-office365-filtering-correlation-id: 7c9c7e1c-891f-4802-8a57-08df5b700532
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|38070700021|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: s3mRuKNSIcV99YTx86n0kvY/Xvrvm78b+xQTquy9mdptBTgHD2w9TLwYSUELqHhl43ykHmFxJjJIiv2ICaJWoRsCyxwFfV8wFnQrGyyYiOtjGHePfRqQ0KIH3BrrP1g5yI5+Hhk8NQKBvS6/Ghup2Svk6uipr//Wi6kO/flP9mHMFnzpIaXzGtC5wah+tUsgUlqQv9sxi+PRchgKugpXqoxHInMNN+bY3axrl4wwP9N79Il+kRa87+EWqL3qG3p5xpH1Vt/SflJz+kJb9/CTUsq0FnuQU+3eFz5hAjE9fmums5QG/r/qKkTR/nOIFkMYTEc/tJCqZYiHCjRteUrIOzprPuy2dWafhYST156YHTxMTJqvwAqs5JSHSbQOjZ8ZVZgIcfLXUrUNvsd0NOhKPPZ/F2Yj6bFee6xIATita3OBUdXqbYyROZrhMRFvBKfuPt7shHIcaU9Wx3lFUoyPJGMuYEe3Xl9fQn6UKAmltB8i1lNhPVk9Ipa1/psRc/fkGDkNzTRrw2gdsjqppkCVuk8q2EwduFu8XUlZHIdl5K/ijyHvaJFddZWw/obyPGAviwm7NlvsVKFG80pwrgj9yZ+B1lAERKtc+XDQb5aJ3w/HA5Dd9Ef8NlJEo14W+Cfi2ZFKS9c/N1Xm/S+ui2OartzoYYTM9tbPpXN7d302TsIFtjeylLljzDC0kWtV04AoZwvK80mT6Tr71HpZaKGpP3xtsVEDIYqf5CyttJWaUuQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(38070700021)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?s9n471w5dIkc4HCTEi7Q7vyrmTU0SINDtAi9GWWtyGxJ2JgxmhWGArH10Ote?=
 =?us-ascii?Q?ye0e312gV/ylc28F1hd7+norBW8p6VSrDGJQOF6hwI2UAW1BzIsinX2YhcDN?=
 =?us-ascii?Q?TOAWTF5yUMPrOarDfNX0oJPHF8jL8v67R1IvXHqUaed3nVaQyf8UvNEl0KCk?=
 =?us-ascii?Q?vnDvHJnIMKjxvpjRaHExE/4qktJl3bXCysLjOqhgK98yVAsmNfiG5XPI1oe4?=
 =?us-ascii?Q?5ymiqbWQeB2Alb0tr8RyguYB1k9VHvI2C3jRaHXLudLYwnQ8B6JkUZf1n7/f?=
 =?us-ascii?Q?hzdcXyZFMX03trtm4lw76xg1XrGcLcdgrpf+4HpZgYuv6woLpc3uSJLskPCp?=
 =?us-ascii?Q?W9QhGhxs45eyNQM+wesJH1pN6hnveW1kULyXdoWLA0763N9AHkIqzy01frLx?=
 =?us-ascii?Q?Tn4ypWXXkViNrjhpsAepmyh8toIa4px5IEMBNr5oJnxsFggTT5inzslLURy+?=
 =?us-ascii?Q?K2BfBdcJzX2pjeAUNottnuMLMoOI8kcN2V9IG9kl47mt4e9CytIkLZ8JOK1k?=
 =?us-ascii?Q?1GQ0ulEGDwP2GhBM8psJR6my7VuRnqVHDKnkY3wB9h5sKssQtjkbRK8ENe57?=
 =?us-ascii?Q?2v1zb7HQOMseFFxeiKAg/P9ChBZpCqGNWJnUWd9s7HmoECSo1iuSbz2+s3NP?=
 =?us-ascii?Q?A4kP7MypxQNiHwHbpv09vt1AoZjLeL6RQG8Vm6Yc+MAuio9K2qJREXbp64WV?=
 =?us-ascii?Q?bh6ewd4P6uhVb/54qgJGLnoB4WX6jnXzbO/XbbAUwWgDf5mxuNVLWLUwR8/T?=
 =?us-ascii?Q?lkrCQ1jw5JG6lmaJgB5FeP637Ck1ZNuKVyEeF/jjfTXwMjrc7Qi7KwRzSauM?=
 =?us-ascii?Q?K2ogrxwMmzREmJCiRjuYplq6a0cz7eszFp/WTO/k9+WltOzHK5YYz4vZSROz?=
 =?us-ascii?Q?CE4xNC2XesDSpC+LRlkAhsHYSAQu1BRM12FqpT5Nz+Ihc1CCZUYU98hn6eCk?=
 =?us-ascii?Q?ogf5+BcdN2kR60qNJ3ppI+hsYR4xV9KidIGk691juoGcpVqmZc7sISK36jC1?=
 =?us-ascii?Q?DXBTAl6wllqaamV9tBrJaV4TvFIlZFCbw1vMcxsFjTz98QDc2RafN42zmYrn?=
 =?us-ascii?Q?tIAFgCez0zpERRXwVKwmheTjxNmGUZyJDPFEFleU9uNqYNWhVzncvdqFXDZY?=
 =?us-ascii?Q?3hwC/f6c3VknV1s11PdOc1NEInQGb6eUm44LGq3BVSARhNUwiei5BN8x//yj?=
 =?us-ascii?Q?YH8UVy5rocSGiwYwzLgTX9Wf4aDUIqjCe8+ldr2icQHtsVXinUdLZBvtk0bh?=
 =?us-ascii?Q?x5XXyg6HjZEPvkvnq7ao6O2vEoEDrNxrcfC3ODAKqI5inB8vqr0fFeGIMOS8?=
 =?us-ascii?Q?RPtTr0fL/dqogYe+PVNFqMJLfP4+QFCgX9KcS4jH0MLIu00RmzGIm8UZbfav?=
 =?us-ascii?Q?IR+YEHSm3qICHl0z/mhGTP4zuu6A20+9+DfKV75BA7a88CHj2+nHRyAVg9IG?=
 =?us-ascii?Q?XliYm3rcjykNqzpQW7gpYIIMETf9962NH1DUcGAcuUAiIoWE/N1PacDjA5fD?=
 =?us-ascii?Q?DOjqHv/PsPr9TI5jlFgPTNsBk2smBeRr9Bcs2gfxqj/hTEF5nmbDrC4jljKL?=
 =?us-ascii?Q?6XNZ++LWP6n4BWotO4w/jZ/nqypNfC2FJ/qduYOZNW8uL1VQ9uYGoeMgIGi0?=
 =?us-ascii?Q?cgYV+NYTlVMe5A3Rtvc5+6p76r/z+N1lXpl3+P9naD55ZkMeP3Ms5KsGdjJ6?=
 =?us-ascii?Q?QeGCAkHDyZOxE+/Rgq6LPwziAD3BMz6k0HffE/CEFTng1rB30WDfDwotGG5t?=
 =?us-ascii?Q?LEZrs42qZg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: EULdphtX0R+Q1fzkiB2x4MXPaqm0xnoXPPZh16PGfrYpc5vMUdg9qBiuj4uUWHp0m6ZSfmqrO9L9NOH8EdA/JPh5CtVTOcerYr+TuaKHJhoohVAVEcQRetpfdP6kSMUy+14qK5Y8pcLY7tjRs31OVDAn3j8njXt24as6GjDgIhKCclqBZtWAeXeRJErkEjZ2IbB88aAcLOXoj+Zil160J5sWyNNxwg16Cx+WS8tJroo+nGqaRGqVL55f5+xh4kVLEH4TNYZBwNy+NUbtgIiN4s9ov0YRy0rJYKz33LvdjIaYwIWQ/DgDWoCvhYRhSD9qF4LbGXGgMLK6yHkJGtS+Fg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c9c7e1c-891f-4802-8a57-08df5b700532
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 12:27:59.0683
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DfijfIBZVaC/G6nVGFaDB6LA2bTcjCm8Fo63yqUgNMPCm3iyTphH/KJ0cEm4bUv0Gtl8H7TsziqaX/CerA0Jj0mTbWWxU6IG7nKr5O5P2cc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7901
X-OriginatorOrg: intel.com

From: Antonio Quartulli <antonio@mandelbit.com>=20
Sent: Wednesday, December 16, 2026 11:24 AM

>When igb lowers its queue counts by itself, after a fallback from MSI-X
>to MSI on resume or when enabling VFs, xsk_get_pool_from_qid() doesn't
>find the pool of a socket bound to a removed queue anymore. Disabling
>it then fails ("Failed to disable zero-copy!") and the pool's DMA
>mappings are never unmapped.
>
>ethtool refuses to remove a queue that still has an XSK pool, but igb
>can't refuse a VF enable or a resume fallback. Keep the real Rx queue
>count up to the highest queue that still has a zero-copy XSK pool
>instead, so that the pool can still be disabled, and lower it at the
>next open. Copy mode pools don't need the driver to be disabled. The
>Tx count follows the device: an XSK pool is always bound to both an Rx
>and a Tx queue, and the lookup finds it through the Rx one.
>
>To disable the pool of a kept queue, whose rings may not exist, it needs
>"igb: resume the device before changing XDP or XSK settings" and "igb:
>don't touch rings that don't exist when disabling an XSK pool".
>
>Tested with the 82576 emulated by QEMU and a zero-copy AF_XDP socket,
>bound to queue 2 when enabling a VF, and to queue 1 across a runtime
>resume forced to use MSI with a single queue (with a test hook): closing
>it warned and leaked before, not anymore.
>

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
