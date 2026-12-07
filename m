Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.157
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642275;
	b=PSAnQTNVjnSGZjdBK7qUUNoaRjq6TGxyfLe229HkI9yH/Vh+dDFdb5ad7vHgSpDYo/kH
	 NwRb6S345FimIwedxVhwUhkuATJxbIVDzcJgisvqM5ic4lg+b2UNNsN0dC/IL4AxZHMKj
	 rFfDoNqftY7o5Tu6fmb/kfYJOi1kTnkrTCmE9y0USI7zBsCMap/M9loeysKw/z9LUc9yL
	 RmQkRBdisBjeOQeWgxzDXWJYTyksodc/bWm0IgJGk/aPfRhjOpbHdpQ+EHXrm9/VCzVUE
	 r/qldfkpyMLVWZpaiJAZ3+qA+jTc30fORmMQRTvBSbrnrH4k9BnY2o5DwxA0GHwSGbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642275;
	h=DMARC-Filter:Received:X-TM-MAIL-RECEIVED-TIME:X-TM-MAIL-UUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-TM-AS-ERS:
	 X-TMASE-Version:X-TMASE-Result:X-TMASE-MatchedRID:X-TMASE-XGENCLOUD:
	 X-TM-Addin-Auth:X-TM-Addin-ProductCode:X-TM-Deliver-Signature;
	bh=mFfa+oj6VLfEf4H79n2zPV4Y/s8hLGJYgv2Mp5fYYaM=;
	b=pWVJmL0UI01wqy4AUUipFKpIfXOLl9GIfQlRuVyNeY07prVgXPn9EuVeDfQbr97hEgWq
	 YB1YURWl9ExUAdIGfp6d2GdizC88QhbqhofiNsHBxVMYtboUQdQ+r6K1veSNmSKmMK27q
	 yWWhk8E4H1tRUli4raveOAcGEQ1EoXiQ1hyyrCiyZAm8n9eU9hRKUUsAvfX37h6pYTE2Q
	 tOoyp7Cq9MDFgZ5lZ/W0jCJENt+O6dBPj0MQB3XBL0B98CR4iXjdZyayo/rG1SGm5p08O
	 0FsRtrgzAEE0qIzvHvLzc6tho6/WskIJamB4rAAYsz5DHj9NaKTugwqJ/b9hrOI0avw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=electrifex.com;
	spf=pass smtp.mailfrom=electrifex.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.110.59.157
Received: from repost.tmes-in.trendmicro.com (repost.tmes-in.trendmicro.com [3.110.59.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B16C606A31D;
	Mon,  7 Dec 2026 11:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B16C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=electrifex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=electrifex.com
Received: from 52.101.225.87_.trendmicro.com (unknown [172.26.33.163])
	by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 9F669C000201;
	Mon, 07 Dec 2026 11:17:45 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1796642257.913000
X-TM-MAIL-UUID: 77f4e332-04e4-4a12-a1c1-60f77160ea82
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown [52.101.225.87])
	by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id DF035C011003;
	Mon, 07 Dec 2026 11:17:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iZqnH6mDXESOfYynNoN12PyBoLpZ3R2ycLZOVfmMDB7+x6q7B+sgvktGwqbJQWjsWIfANr+/+lGAsJmLdC7T27ljC1wUg5nIISiAsSsIIjefdLwSg5P8hdua81+wMxFndmFIxd/vDJ85HfH8XE5HGB7WEe4+ds0zWToAirNG7TtFGRLhd+zByH4ale154MZwRKLy7mJQv5jjGbgVZKJ1vrjMyCBQw9ahXgqWRALjwFzBUwPQEmXRn3jzwO83sorA/sk5zWlqZnTLlHOs2E36m5imLNxA5zy0sc8o4tHCiCzVQ+mHoHxygbhaQwXJy1rYfCx/A8YfCeJhZCBxnLWchg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mFfa+oj6VLfEf4H79n2zPV4Y/s8hLGJYgv2Mp5fYYaM=;
 b=Z88K8e0Fve5MgkRRBJx6QBz1FScPh0pKZ4bjI5UYwFmOObiZF66g261QcxoSkyeZSZyTIIgU+SnQI/GPkw9r1lovQ3AXbylMY6GwJOeB6OgpPSJfyF+VeKhxUUv7xdrKNlNUwPtkP2u6aGu0mmvLuA6DQZ+Rkv356hdl3t0mo/zezLLSDOAU7h8LwTZWTmlFJ+EMD+xhmSniCzXqlZwwWe89ga5ToeU5Suj7mhtBBpQ43UXVHqqsCCvtR5fuh5Vp3XNXAhi2poLKBUK3b8KgcuppIgDgQAUPnQhWEsJ2W9212ZMhJN70PLlFHgF9FF3H8Xps12NJGGEqFkUu0PTRJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PNYPR01MB11427.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:2cc::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:17:35 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:17:35 +0000
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
	"alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, Russell King <rmk+kernel@armlinux.org.uk>, Sam Edwards
	<cfsworks@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>, David Wu
	<david.wu@rock-chips.com>, Lorenzo Bianconi <lorenzo@kernel.org>, Johan
 Alvarado <contact@c127.dev>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: [PATCH net v3 0/2] net: stmmac: retry a failed RX refill from a timer
Thread-Topic: [PATCH net v3 0/2] net: stmmac: retry a failed RX refill from a
 timer
Thread-Index: AQHdhjsyM8Z9i3t4DkmOgmLE30YSFg==
Date: Mon, 7 Dec 2026 11:17:35 +0000
Message-ID:
 <MA0PR01MB9217FBE758C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PNYPR01MB11427:EE_
x-ms-office365-filtering-correlation-id: 941597eb-6a23-49f6-504c-08df5453b22d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|38070700021|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003;
x-microsoft-antispam-message-info:
 4f9mLPK+2jlX+3FXulf+zyXIfpxBD+W/HLME/hKHQyZhHGch+OLwB/RWzG4O5HvbyIqD7YzH9vSnX+Kz1ja6wt/8cXFixOOFyRXykYdU/QAUYaDuP4tOJZLY+KPo6J0EqMPVJObt2Y7vYx3lPEY/2zdQEWRw3+IBrpwnno6Oh67QWMyNVldS8+jRzIuxnvHFY8nK1o0jmo7eYvZdNR1U7nMZTNYaqnrmerVu85gxVfvkdvCgThf5kS+W5xXeT7UhJUJV6A73V3ajSi8hTgANQ9fZCrKWYaFN4ExS91nTJpD/ZhaytpFfJY0C6r8vmYg+ZykA6sT7Nzqys0llJwH53QP0s4gyC58kYDE0EjX/qlCY2ztnIpO2VVXUOip8X1eqNlXzUeDsOyyVgRhRhtj6sifRSecx36q6g6ba5sMhlaJO58dZhXB/1sDXs82ur34Q560CaPtX8Sln/ZfCQWjmNYkRGEXMBgCDFQAormzCyp3WphTEF/ryFTbaopx65am5SVUYUN7T1RMxWJEGkALrkVTh6nXYc3d2ZjMvmi4H/CSQ3CX7d/lrcW1mrQIl6XpBlSbfTfbfK0Jfyb1PT6a0Mxcen0LhjZODNCVx9txwc/Wj+x3zy98bvobbBVdyN5uaJNtoSoHOZwUGLqeN+hackgiwQCsN9r6rVynbsVtHWwo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(38070700021)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7ulXRxUWtlTdYHt+OadHHYaBmlcEYZlRQsr0GGFJAHLXOE+huG2x6CjdmT?=
 =?iso-8859-1?Q?yk1HR+ea/bIeeuwCggjQAV2KGStKxJB+XOPN6ul7BhA7ss1kdAdktITQdY?=
 =?iso-8859-1?Q?KxwuwhDyA3ExoETsr4hBTNt/izftP1GKzlpYCf5U8QCfinlN3Zxqsh2QvV?=
 =?iso-8859-1?Q?q8ad8LWQ1+kfqQpLWmY+HxXS7LTj3XZO+OHs7yT959c12HW0CPANNMG3Ak?=
 =?iso-8859-1?Q?WkjpgW5wROBHEjXlIQZIQNlZe770xOimRanJtK4MUxep8JW48IUk5DoArR?=
 =?iso-8859-1?Q?IkZe1HwGr4V6Nhkb0wkfT7fpKd82ma95Yvf2+TWAWBm/97N0u6LJsiAIXN?=
 =?iso-8859-1?Q?MmxM79JDn7XuhctME81YpCw4I0sn5j+GsEPWEtUv6Wcuo0y+CwinJKdmO9?=
 =?iso-8859-1?Q?9HrouPpUWORVXvKh54u+8s9Z4uC1tU5aMee62boNubH84rqPcmb9qonWEe?=
 =?iso-8859-1?Q?ZbbPhM1+BGNTWmvSCwb7HkqoC+jpZMj85QAHNPlSt2HGTaQ4Qef/PuVwbl?=
 =?iso-8859-1?Q?z3htRvlK44zd15TYKClBLe+HUUPx2feg63qxe2YeRZcwVCLSSBEXtrZxu/?=
 =?iso-8859-1?Q?89czLOKf9BtMqMnf4HLRypBJWiiM/4SnlVS9mAuckmRv5VhPZJg0U2moT2?=
 =?iso-8859-1?Q?4E5w2O/EK7InYgRJgLIj+GwLYJ7fA1LP3m26DRRrA+MsGJ3WVOiZALvueo?=
 =?iso-8859-1?Q?rCWetqNvKMLG27BVY2s23ih9qAS1BfEPxl9zyGmdIWy2q9ZKhfs19SSHTA?=
 =?iso-8859-1?Q?7jJLJODShgicNzHcd+0fa7MpcjvISG1Lp+HFsoJQgIzUXGXoTQK8dExBQT?=
 =?iso-8859-1?Q?Q3qn04C/JpZREYZDaG0593UvshmZRRVO5GXXkCIwKSqPN612iYrzEYMi4T?=
 =?iso-8859-1?Q?UfVeGDPTOLrTt0pczVwTfpqCyKkyxNwVhlLG7P+UNNar0PWWsKFDwjDgbT?=
 =?iso-8859-1?Q?iEeob7JJ80ntR2G0CR+EHsp7M9TQVi3GTnu0V1BMfb9UlO31uzgs0u1jKR?=
 =?iso-8859-1?Q?dtqexwMI86fifnY4Bc9NWuOgKUg5g4Kje58M1XNuonVrCzfcMYGWjtoOra?=
 =?iso-8859-1?Q?WITo3eb65yeHVMYLvEZgMZZSsdCwm4p3tQPX5hOo9VAwh0u6cqQUufn/12?=
 =?iso-8859-1?Q?/3i4hs6c5mGb71KRkxYQKp1IBWlytnej+6tBbSKyes4u1Hlgmmzug3cgnL?=
 =?iso-8859-1?Q?0wsisXOfnPcnRgo4g3OGPhIT4vB4/cau5dYfCj+eHdJ3A8TnvgkCY8P7GI?=
 =?iso-8859-1?Q?NEnkny4VdVgdFr+z8Mnp1l5fgNL0ZDbZrHtEzh87TnpSEkGVGgZrLMcnp3?=
 =?iso-8859-1?Q?o1z71Jz76CatfBw3xDxhEYKJawqaVhkDg6fPzaqIvB3iK1sGONUXi8XUmX?=
 =?iso-8859-1?Q?FBdMEZfWrLhhPGFn981JTciOpIr+07B83+S9ls/o8KxLOIaklTgJIVvbN0?=
 =?iso-8859-1?Q?0B447fdXmJlqaX4O2ZoWeiLKLMyAwhSsosIQOjGymLYWmV5T3i0y348pQs?=
 =?iso-8859-1?Q?oxs+5mYtLunOLtE3Gl+Y+8HbUGoy8Z86k3mzAOTv+HoEr4dvZhZMPL1sJT?=
 =?iso-8859-1?Q?eSVmSRgBGnCACmI+AiXGfpSrs6EoWWP9XLwkgGTS/T/uHDS050zyJmOAq8?=
 =?iso-8859-1?Q?CqOJ0lnuM1eYI3Wmf+IWrTwCyXoVK8YeMtouGUbCTDPAvOW90BNk3+8zxs?=
 =?iso-8859-1?Q?KA4Hbsppf3vi8ZQ1B+DN3Plz3w7JrGcO7VyhAA3EWsugLFNtZ5GlU1P44p?=
 =?iso-8859-1?Q?OgtQ2zKlmVs2rAn7rpOLvZKjmFMFO0SpLDzEeeM775kkw9Lbq76dOKvsAI?=
 =?iso-8859-1?Q?tFhtkC1iDr666HfmgWrBhxkCwc6I7EebMw9Ch/yQmZQgbYm7gXhN?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	ZwE2eZhiMFnFkBF/zjA8flWUcnLAvMWm0gO0nDusvcjHS3xAgRWBxypeFTBGsARYKZVOZLtVQA3znLqg6M13Jn+N2DsvW5tOsq3570aPcGDtgsDi7hDt5Txr60/68IRsjLVPARXrwKVVwJBJ+b54NK/st2WO5FK9mdDtRCWHBHysdi2tSuNCzNb1ef6ItutlQbuMG/3Ld1UaByRMo1AntGLk8VYsqwEyhn8RO6udSs7OkC7sUOcGclVH3PZaL8Wlq8K3QAUIVB+LJu+57cNH4UFLuj+8T07TR78bUUHpMG+5AMGmTa86ANP6qcqsFH9n9sql0zzU8mCalbYjuPfX1Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	XsWBhUKXYazBShpc1yXJjURQ+1qRT7Ggvwpr/luowxxaF5T38/wdfX+RPY8S7LlojtCpK4sdbmQRYJEx1cvlzP5wVXOAvTjU0d1g8cgiRU8iRFUESoIrRVY7cFidXU9P8AKue2aP99cASv5bziSd8BxTXH9nejsxfTOXBp1l11miVSIc2f4NbNr5gH5PS34RHyr1aVL+ngajqYUkiR/r7Pqn+nv+K8udCaSkijMqvHx8cgl/E5+GzKtwvY/vaEV75kcwFz06Zt7SEWpiY2CG0nHdbCcotb6wPQeRCTy90vkOZw6CNON/Ey/WtDR6OuKfdKJkZsx14k546yEi6Ro2OTBdbLkdxr8eL6Qw6Kk4hNikUZAqlWLAxM2SlXHan16PkWZUBGR82Ql3Vr6uU37YqnmtMjoKt4BFUqqEJreoNfzqzmuRGL5M/8iKs6QrKVOjB6Wqq4cU2g9Pv4J2gwdJj6EabUhOth81/VoA+ehKAg9TzO/i44By7TJ8LBR5FnJBXi/vJCHUR/zkxjQ00YPRH/aWdsoHP+vym4wMZhAVjs6lwBWcpNhMyA/aXNhpzzuuXj/j/htpKYgmlsXoTuioudZMnC7wY4FUVuuRnnNo6xo=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 941597eb-6a23-49f6-504c-08df5453b22d
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:17:35.8198
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vMcC6vBOTpNoK7RFeHgWQ0HTbk/sCoyo8gGNpCk1NTOraG97+FTPcW3kygiz+qhwL9AvZMtrHDxxfKYB4S9jidO8lKkLOZ+YihDunx9Vb48=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNYPR01MB11427
X-TM-AS-ERS: 52.101.225.87-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30366.004
X-TMASE-Result: 10--8.559100-7.000000
X-TMASE-MatchedRID: dINss54RBNNpxC8eKP9CCn0R968WXL3fa2iy+hqfVDya0bdgqtu5hH13
	sPuZ3f/0WKrJtLbNtMNW5N3GJgL8+T5OjhQUaUB6T+vZ3ApQRafAEu0pi7xsS717LMHN4brAbS1
	SzkIfyPuB9oTiyB9ak3rzEVH+wcH3mwqxfRcII1umPpX7HISirsY6TFiqik5DJK3W7nqk58CPL6
	eNidW+HE2HazuMwn6DV2ZL3Le+KN95BzMVCHZcS+T5AnjO7TXtm8XviHl8NHut/6xDmpJ/LNFVo
	Iq/M5jb5JrN9/h+EXVNmucNoPCulpl3o6S9JdBD4z6zHqVW+oJWPx536TZMQCnjnnPkFB/028gA
	xP/Ts6IHvfG6dvIqunkymWss+DP3+H8rgra0U8786EJUNeyzjWOsF4ekxmofj5FMNQUpwMB97B1
	gHOGc7A==
X-TMASE-XGENCLOUD: f53ef49b-4046-4147-a39e-0ff6280869c6-0-0-200-0
X-TM-Addin-Auth: sGkqeaSqTtkJApfMUfazfQbYdroEO8XP/i732FgIfaleje1GJ1VIVspdizk
	FWHbRvEmgho2syvcrpQivLaSH2tSyaxl6LzUMclBSMRbkaqwGqFWd2oxtn8JFKcs4jnr0v1vgA1
	Q3YVzZrve/WHdHYve8szqUfZISta/NacxgJRR4UrRmqZpN/68PrXIEIkpsxVhxhbBbjK/SeWbd5
	5fVAUER1+08Qo8xFZA9ehuZe30qrRM/fMsESYFb001hJUreYv5wuYywKQlmcKTe5qiK8rutjI2L
	1/qAVnfjr5Pel2dDobT2bcibq+nYxhel5l1F3i2lDyRxOAJTVMc8chEwXg==.KUqpBwtfaA2K1i
	X4cLmUBWxRHtx1T3ta+NxiwFe2Qz2cmFWuWvrLok8PrTg1/D/urtNCzKLDYOfL1tGWodELQAOzH
	PhWgZYv9N9y+/L7BEoNA8P/psrrkKfdNLHnR8zGk6FD22HmymzJGmczeTZNKmiJ6L5Psbe8+0np
	Ev8IRvf3sSE86FHSLfhU3C35l9kHK5lFdBsuoDCmnjrfM0y5qD40GmIjAv4aLi+uq1xuU6fwxfe
	plZiY0SS7oSSTbekVqcnLP+iBvpEt5R9SNH8NkITl6sCpa3Kg7vIwavOtf8SM+TeI6j3Y8ZUr/s
	Q/zlCabowfG1fIjUsbqx0DVA2FBQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 89813A452AF0C9509691207F1BEE06CE

When a page_pool allocation fails, stmmac retries the RX refill only=0A=
from the next RX interrupt, which never comes once the DMA has run out=0A=
of buffers. Receive then stays dead until the interface is reopened.=0A=
Patch 2, v3 of the single patch posted before, retries the refill from=0A=
a timer.=0A=
=0A=
Patch 1 is new. Sashiko's reviews of v1 and v2 pointed out that the tc=0A=
block callback can leave receive dead in a similar way. It disables NAPI=0A=
while the RX DMA and its interrupt stay on, and napi_enable() does not=0A=
schedule a poll. This is pre-existing, but patch 2's full-budget return=0A=
makes it easier to hit, so patch 1 comes first and patch 2 relies on it.=0A=
=0A=
On net without the series, a tc flower offload change under an RX flood=0A=
stops receive, also with the RBU interrupt enabled. A failed refill=0A=
stops it with the RBU interrupt masked (here with devmem), as it is by=0A=
default on dwmac1000 and XGMAC, and on dwmac4 before v7.1. Both patches=0A=
were tested on an ADI ADSP-SC598 with a debug kernel (KASAN, lockdep,=0A=
UBSAN, DMA API debug), with no reports from those checkers.=0A=
=0A=
Changes in v3:=0A=
- New patch 1 for the tc block callback (Sashiko).=0A=
- Patch 2: drop the refill check in stmmac_enable_all_queues(), which=0A=
  patch 1 makes unnecessary.=0A=
- Test on net instead of a 6.18 backport.=0A=
- Link to v2: https://lore.kernel.org/netdev/MA0PR01MB92174ED1110DC61766D59=
1C4FD432@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
- Link to v1: https://lore.kernel.org/netdev/MA0PR01MB921746F36D90C7080287A=
CC9FD782@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
=0A=
Anandu Padinhare (2):=0A=
  net: stmmac: poll RX after the tc block callback re-enables NAPI=0A=
  net: stmmac: retry a failed RX refill from a timer=0A=
=0A=
 drivers/net/ethernet/stmicro/stmmac/stmmac.h  |  1 +=0A=
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 81 +++++++++++++++++--=0A=
 .../net/ethernet/stmicro/stmmac/stmmac_xdp.c  |  1 +=0A=
 3 files changed, 78 insertions(+), 5 deletions(-)=0A=
=0A=
=0A=
base-commit: ca35739fb53ea494c12e82a5fada934b4cec1fc8=0A=
-- =0A=
2.53.0=0A=
=0A=
