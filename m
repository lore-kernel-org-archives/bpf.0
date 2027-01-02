Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798882560;
	b=qV9bIyEMOBhH9ShqDF3ymSuhjkcquEGXOTqt3XcxvBkjBaOfypt68hjmzIbpC85fXjz8
	 QrNlnxeS8fqyxE1p06r3zerQCfw9Cl3dJDec9s5M9i5aH4TYk9FrUZwUF+rn3YyNDkPqA
	 gT/JdMHgXr5+GUbH8Iaqkc5xzSH+0t5HMMpXy54cm0IWszXr9n3OgruwSSRnwOPGnd6Mx
	 nUYxz4p8dRwCBOWnIaNg2lKGwx3HFuqX5P3H4jofCdpHOrfEWO6gxEAOikXP6eYRGK8qg
	 Ci0R7Z41Dmo9oiVaT0IT1H0K5sxk4vAFIFm4F2epd1x+ZsXMiaPKw/iyBDsNBSnKDPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882560;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FYfN21vi1pVmel+cq1YkswIgosuDYrZEPS6mP99YXxQ=;
	b=G0B4j4wzYbkA7gYgjv9wsQxcrChA8h5eb3H9sxndMN4eo2fX6ASPybpeCBoMt1sTjgSm
	 ISTMuPuBQHVNcFJwsniyo5zZcJd+4HuOSJpUy0Vo0KE2stHyzqMTDtdl52pnPaNJZEnRl
	 rv81d5hZpRr4tbvixFSBBJ4HXnnLC4/agXpm/G6RQYA75W41LtURFvXvnODgGYwupl27q
	 Mt8bSqjf6QtOSEUmNUBM+5rm1GNxkmyQWXO3eNu0YhgF1E6sB/NBvof1roQ/s2ib1ydnO
	 Fog9bOvD4WMUUXHjYYp+ViU8p/fG6pMfkfowmYJDe+b5guvKeIG1X3pGKDONUj7Hsaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=l3sErTaG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.0
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010000.outbound.protection.outlook.com [52.103.32.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0056E606A31F;
	Sat,  2 Jan 2027 09:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0056E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=l3sErTaG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JdDIcwi9pnZUahbOP1RSXg1+ykRG2fePcwbn/ooyRjKwIUcVnwpFxF2gHxayTmWuZbLFlxyan0dmC4Ao5s/icpQ/GIy+WKqVVdFMRqKl7CFnXlSOKHY5P+nN9y6cakOSwswzSfWaJlO0eZcAAwf3ip+5aauchucqvW9l/9w30qcl9MeB3xHt8wrGLS8Er85Uuq003iDmF4JV4EWyg3G2OSHvjDN5WsB0ltOehd4rgY8dmcM9k78EFVpoW5AES0bf4GIk8MiIaMeLHrsdDkDK1meoztsAz7FnaYrGp1akbR/lE01cl4mWxP/lHHv0yuKrmuOee6VuYx/qe2av4O6Prg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FYfN21vi1pVmel+cq1YkswIgosuDYrZEPS6mP99YXxQ=;
 b=Dxh8A44J/3ctk7dniArXCcOMYr2wSALOZw4DhUeJ6Xdtgk9wVDCe2juwNL7q6ENgimme0K06jk3md8tAO9Ol70XHEFVlSrwdkdLIbZM39B3coyVEin8JcHNfQOPucd6MwBAtJTfzM9VIpr6huWJVwPppRlKSWZyk8inB3QoBrUBIQHPA1P1s9FQVW55nVaFfTgv5hSuvbknjzXa8maiygpQ00gdGyvxO+ZWb4AMKgm4EH12llZH6Wf7Sgurcf5WjojeLy3fyy8XHbofHbRKD+xtLDgXWbMLkiD6gscKPeF9lfQ81RyuAKAnATTQ3EM6gnco9ZT4jZqwzVIkcBcVuog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FYfN21vi1pVmel+cq1YkswIgosuDYrZEPS6mP99YXxQ=;
 b=l3sErTaGz52seDo8U3koMg7+y3AtmeBX0ndQiifDnpumh0DmlxI6pYh9p0Hppgt70Cg26lWwlW/sTMbY7IK9TV2YCp3TDomQRQezYY/YV9drBM6ZxsVF2TOyJVo/sXlRF0mWqZ/39RndxjcnClb///Vhxi92xKrMf991t6xELUpVkLBn+51OKbesg/zo2NLEAQNTayPs6NYbqR11+3zvkb6jhldofDdpingH5Dn9/vCxloL50A3Ck3N7pnwc8sVth4XPdaXyWM+yxLvzcmjZ8KAl9jHLtBiAww/dGumGZd4idZDH9uoxYMPcpPDLQk7fS5KeVyEwmhP69n1jVvOT+Q==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by DBBP194MB1019.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 09:35:55 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 09:35:55 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Andrew Lunn <andrew@lunn.ch>
CC: Sabrina Dubroca <sd@queasysnail.net>, Minjun Choi <sbfmt06@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Hannes Frederic Sowa
	<hannes@stressinduktion.org>, Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev
	<sdf@fomichev.me>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH net] macsec: drop transmit frames shorter than an Ethernet
 header
Thread-Topic: [PATCH net] macsec: drop transmit frames shorter than an
 Ethernet header
Thread-Index: AQHdmpyqTle4G08S3UCV7hDfxXAjIQ==
Date: Sat, 2 Jan 2027 09:35:55 +0000
Message-ID:
 <DU4P194MB2971E0D6FFBB7CB78F8EB942A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20270101-macsec-short-tx-v1-1-9f97a4b40706@jamessawyer.co.uk>
 <3a2426e8-e593-40c3-aa92-58c53e9cf6e7@lunn.ch>
In-Reply-To: <3a2426e8-e593-40c3-aa92-58c53e9cf6e7@lunn.ch>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|DBBP194MB1019:EE_
x-ms-publictraffictype: Email
client-request-id: c42cf09c-1d4d-4635-a694-9fa2f0b650d4
request-id: 311d5750-8396-49ea-c75d-08df68b3cced
x-ms-office365-filtering-correlation-id: 311d5750-8396-49ea-c75d-08df68b3cced
x-microsoft-antispam:
 BCL:0;ARA:14566002|12121999013|25031999004|261223233016899003|38102599003|31061999003|51005399006|8062599012|19110799012|8060799015|24021099003|55001999006|15080799012|22091999003|37011999003|24121999003|4140399003|25010399006|3412199025|4302099013|440099028|10035399007|102099032|1602099012|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?U2pGWklJRlhwUXVUajdQeDBWeFhRWUFsbDlDUmRuNVBLaS96VFhKVHJYVkgr?=
 =?utf-8?B?YnFWcFRxdzZBWmdPQ1hTUVpvajBGODlqNGxobVJXS0RZc1ZnT3QzS0RjK09L?=
 =?utf-8?B?RGZNUTlFYnk0bEh0T3ZMcnhkV0VqUy91b1pLUHloV05LWnV3QmtOWmZ1MGwv?=
 =?utf-8?B?Tjh2ZlhnbUpGQWt0Q0lkY25yenliVnFDTnhWMWlVTVdQTlJqbG9TeDlCeGl2?=
 =?utf-8?B?b1kySXhQWlZnOVVsOW5FTm1uVXlRWlRRYUxOeFgxTzlwLzg4cEdoRXFLMUFY?=
 =?utf-8?B?eDRSaHBCMkZuK29qVGduUm1iV0dwYzB6NGtkNE9qMG01cDNCVFBzRlI5emxn?=
 =?utf-8?B?cFhtRFNQNmlMVFZXMDQzV0xqdVZmZXZ1SnFCWVltQS83YiswTjNVNDhYdER0?=
 =?utf-8?B?aEtvb3F3M1d2aE42SnlvS0lnSlppN05kaGFLL3pDdkxrQkZBNlFpOVgvOS9G?=
 =?utf-8?B?QUFIbm03SisxaFFNczZaVTBmeTlUcmtTdWI2N3VjWGpPZXAvTEtIaVFubkNm?=
 =?utf-8?B?bUlKWnNucURQTmw0dEFuc0NSb2J2cWxwc21Eak5oUFNaK2dCejlrQ3VSdDNL?=
 =?utf-8?B?ZmJlN1lWUS9POS84Yy9ieGtlaGRsMmlhTCs1TUZYSW56N25jUFdibG5ZNlRi?=
 =?utf-8?B?QlIyWHd6WVl2bFpCMGc3SUQ2RWtCa0hUZS8wNlJnRUdlSEZVZGxNVEt0cHVU?=
 =?utf-8?B?dnRLdkN6OTBmZXBJR3JheVh2SW4vMGY0Y0FvbU5RMFdWNGREUEt3ZS9mTjlk?=
 =?utf-8?B?NDF5M3BSK293QVp1a0t3UlFTS3RGTXAwNXJ3N0Zxei8rNXpmR3NvazVpTWFN?=
 =?utf-8?B?Tmh2TUlHdWFjelF6Wk94dWM5VkVJV0l4NUlxTVJaOExzdndwRVpBWW9FL0FJ?=
 =?utf-8?B?OTQxSWxCdFBmYmt6c2k5YTArRGpCZzk2alFOcTR6Tlo3VmlGZm9ZcWRVb1k4?=
 =?utf-8?B?dVdhM2l1SG9CdkUyYVJudG1nTjlrcGlxZkRmNmtucFlCSEtlMlM1b3JQUUtU?=
 =?utf-8?B?Nko5WEJmaHk5WTB0c1BLZkdIOGxVbzZlTWxOeTdmK3llamZ0WUtMT1dxMmJk?=
 =?utf-8?B?eTR1dzE2ZXUzZTNCUCtudmZ6bFIyMkxHaHNXT2g1T0hXK213amZhb3FoSEVH?=
 =?utf-8?B?c1FoWGRrOHNCLzF0RHZ5a3NoR0c2a2RQVE5yT1pGZXlkaHhOcmRJeEo4UGpl?=
 =?utf-8?B?ZlNqVlVWd1BsTWkwc3pPRDBRSG5UaW9KbFFrVUJZYTJNTEFXUjRiZFFFSHM5?=
 =?utf-8?B?dTZmTDZzcUY1cUlmVWVzTDFhRnRhcDBxd2NHbnFkY0xZZTZqZ3FnMVBVR1Vw?=
 =?utf-8?B?Ni8rWlhuQmk1Yk5sREhoTkROL3plaGNCZGxNbVNuTHJMRFQyVnZLMGpCK25x?=
 =?utf-8?B?cEkrV3k4OEZzVzNJNmtuMnB2N0g3ZHdiM1d1NTJCRmQ2SzR0NmdYNTFwaDVX?=
 =?utf-8?B?QzZsTDRxSEx4RzJ1OGhPOFZFbjlwRHgxTWUzQVp0OGhRakFxZ3puYW41Qlpt?=
 =?utf-8?B?cGlEVm53bjRlUkRlbGV5d1JZYm1DK3RHSS90NFo5ejY5Zk1pUVp4NFlCR1hV?=
 =?utf-8?B?dHl2K0xZbmVhWnpzbGwrMnJvUjJmMkRRNHFTUnkvYUY3S0tiN2UyenMyRlhr?=
 =?utf-8?B?WUp6RUt6ZWJrbHgrZnMzYmpSb3I2VGc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UXhKZUhocTNqRFV3M0hEYitsVEpJOXgxSGtsUE13WmNRSjBWVUR5bndiWGQ3?=
 =?utf-8?B?TFRZd3lua3BXWDNkRk9LTW5DSGdtbTRDRzIxZk9UVnp5K1dQM0lMVnNVNmwv?=
 =?utf-8?B?Q3lhZEhlQ0J6SWUrRENXbmt1alhENm4xczBwWUFOZ3NWM3FFNnhwVG5JQlE2?=
 =?utf-8?B?SmRLcWg4ZmZmL0tIVERHTXVWQzVrQlppcEd6Q01teFltV0xld2c1Y20wcE05?=
 =?utf-8?B?cHJPbndDOStYckVINlhySlJ2Q1E2aUdiZXY1cFdCVkdvTlNDRTRpM2pSRFJT?=
 =?utf-8?B?WnBYd25pS1AyMyt2dlpXR094aFNnOUo5dXlGRFJvWDJ2K3FCUTFIZUJGZFhE?=
 =?utf-8?B?Z3d3TTI5c255TFdTS2EwNjBiNlpudEpDclBmdStJblZrdVFuOVliOER6TnNG?=
 =?utf-8?B?a3FVcXkwdXZWek1Odm5CTlMxaUQ5MG10TWRvNWxUa0ZyTGhnNjZFNTlEaFRR?=
 =?utf-8?B?Y3p0Tm9mK293d2RNSS9ieUJZYWxpZ1JhV3ZHY1JneitNVzFDdHYwYVBSQzcv?=
 =?utf-8?B?amJoak9rZ015WkhFWUtrQnZaVVFJYnhNRkt5UE9iT0JuMWV4aTlUcHZOeGcz?=
 =?utf-8?B?RlF6aHdSVlQwU0dVYllUOEprSklHejVZZTQ2WHhHdEVGa043M3owZGsrbmRk?=
 =?utf-8?B?dmp5MXR5S1FXbU5zMlc3MllQV2NEQkJZN2JvbVdBQUR5QXhiWFJWR0FQRXhp?=
 =?utf-8?B?SGQvSklCR21tS1VXY0tvT3pGZ1RGN1BxYUIrMUoyZllaSTlCNmlkZmYxelFr?=
 =?utf-8?B?TkRwbDluQTY4UHYvTzRvZDE3ZXhSYXlDRUdDNVNQM3hzWEpPY2xvSHdUSU1z?=
 =?utf-8?B?TGdmVW5GUzJtSWJsdG5lek81M3hyTytjNEdtYmFSNzNjVGticDdBQ2ZUZEE4?=
 =?utf-8?B?ekR0NU1EaFRlUXFNczZWOHhRNzh5bUl5Q3FsUW5Da1ZLMDR1VGt4eW5BaGhO?=
 =?utf-8?B?RUVQbUN2R3UwMlJhS0YxVElsYll4WWFTd3NjbjQwTHNlcUpxVlRUNFdBZE5l?=
 =?utf-8?B?WEtSeE15Zjk0blNNM2hpUlhTYjh5R1Z3QTJTbDBEZC9vVWxKY1ZxTEVTbFFk?=
 =?utf-8?B?ZzNwOHh4bEpWSWlDbk51SDMvajY3dXlSSUR3UUJHTW0rZEM0bjFzSUNpazFK?=
 =?utf-8?B?YW1saWtGWFBpQzhjTXkvMU9va0VhLzhnVEtjYitHRVNlbG5QbU1uSGd2MEsz?=
 =?utf-8?B?ZGxxcHpqNE9FYkFWb0RpVG1hUGlNcXAxRlZ1MFpWVHZDUGozNE05akp6ZnFL?=
 =?utf-8?B?VXpXTmNyUXhmWStqRDN1VVFURUVUS3dPNnlEV0FxYnVSWXFoS1BjeS9GK29H?=
 =?utf-8?B?ZjJQOWUxYjlWYjl1VGtGTjJ4N0IxY241N0RJbFhwNWxESWJSajZNYXZ2NGdy?=
 =?utf-8?B?NlVSNkRQVEFJSytsNTVna01BRlBacWdYeGNraExhVGpRdjh6WFNEcUFNM0VR?=
 =?utf-8?B?YlU0TUN2OVYzdkNYTXpSNkpqN1JHWDZ0VnVvMUt4b2JPNDJTQ1d4ZHdPdW9O?=
 =?utf-8?B?ckJMYWFjeXZ4eFIzMzJDMkI0bW9ITUZHdlk5SlVtRXZQQU1leUtqay9WamdY?=
 =?utf-8?B?dXpZRjJlcFZHb1MzdzFVdFZMMFI5WCtDWVY2TGdua3BzbDFXZDdZVUtRMlZM?=
 =?utf-8?B?OWhwbmRJWTRLRjZ1UkF3ZEc5dHlBeGwyKzlJZm45UFplakJWUE42N1I1aEFp?=
 =?utf-8?B?cHhTTHMxa2NPSFRzaEpkc3JxVFBYUVBQWmFOTXBqejIwSUZwSUZQRU5mZFF4?=
 =?utf-8?B?cWhndjlyclkvMUt5WUdNVGtVdGZkR04zR1FXWDRQMk5ha2xWaThpWGFyVEVH?=
 =?utf-8?B?MThJZ1UrcE4vNldreEVsUkFrTFpqMkswWVRtcGQyRFZtakxVREh6a2dRbEg0?=
 =?utf-8?Q?/MkrvVlnkSFcJ?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3C419DCE89E21B49A019E5D395256B26@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 311d5750-8396-49ea-c75d-08df68b3cced
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 09:35:55.6290
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP194MB1019

T24gU2F0LCBKYW4gMDIsIDIwMjcgYXQgMTI6MTY6MTVBTSArMDEwMCwgQW5kcmV3IEx1bm4gd3Jv
dGU6DQo+IExldHMgZml4IHRoZXNlIHNlbmRlciwgcmF0aGVyIHRoYW4gcGVuYWxpc2UgYWxsIHRo
ZSBvdGhlciBwYXJ0cyBvZiB0aGUNCj4ga2VybmVsIHdoaWNoIGdldHMgaXQgY29ycmVjdC4NCg0K
QWdyZWVkLiBQbGVhc2UgZHJvcCB0aGlzIHBhdGNoLg0KDQo+IFBsZWFzZSBhbHNvIGNoZWNrIHRo
ZSBtYWlubGluZSBsaXN0LiBJJ20gaGF2aW5nIGEgc2ltaWxhciBkaXNjdXNzaW9uDQo+IHdpdGgg
c29tZWJvZHkgZWxzZQ0KDQpJIGZvdW5kIGl0LCB0aGFua3MsIGFuZCBJIHNob3VsZCBoYXZlIGZv
dW5kIGl0IGJlZm9yZSBzZW5kaW5nLiBNaW5qdW4NCkNob2kgKENjJ2QpIHJlcG9ydGVkIHRoZSBt
YWNzZWMgY3Jhc2ggdGhlcmUgYmVmb3JlIEkgZGlkIFsxXS4gVGhlIG1pcnJlZA0KaGFsZiBvZiBt
eSByZXBvcnQgYmVsb25ncyBpbiB0aGF0IHRocmVhZCwgc28gSSB3aWxsIG5vdCBzZW5kIGFueXRo
aW5nIGZvcg0KbWlycmVkLg0KDQo+IElmIEFGX1hEUCBpcyBpbiBjb3B5IG1vZGUsIHdoYXQgcGFz
c2VkIGl0IGFuIGludmFsaWQgZnJhbWU/IEtlZXANCj4gdHJhY2luZyBiYWNrd2FyZHMgYW5kIGZp
bmQgdGhlIHBvaW50IHdoZXJlIGl0IGluZ3Jlc3NlcyB0byB0aGUNCj4ga2VybmVsLg0KDQpVc2Vy
IHNwYWNlIGRpZC4gSW4gY29weSBtb2RlIHRoZSBmcmFtZSBlbnRlcnMgdGhlIGtlcm5lbCBpbg0K
eHNrX2J1aWxkX3NrYigpLCBhbmQgaXRzIGxlbmd0aCBjb21lcyBmcm9tIHRoZSBUeCBkZXNjcmlw
dG9yLiBUaGUNCmRlc2NyaXB0b3IgY2hlY2tzIGluIG5ldC94ZHAveHNrX3F1ZXVlLmggcmVmdXNl
IGEgbGVuZ3RoIG9mIDAgYW5kIG5vdGhpbmcNCmVsc2UgdGhhdCBpcyB0b28gc2hvcnQsIHNvIGFu
IDExLWJ5dGUgZnJhbWUgaXMgc2VudCB0byB0aGUgZGV2aWNlIGFzIGl0DQppcy4gSSBkaWQgbm90
IHNlZSBBRl9YRFAgbWVudGlvbmVkIGluIHRoZSBvdGhlciB0aHJlYWQuDQoNClBhY2tldCBzb2Nr
ZXRzIGhhdmUgdGhlIHNhbWUga2luZCBvZiBlbnRyeSBwb2ludCBhbmQgZG8gY2hlY2sgaXQ6DQpk
ZXZfdmFsaWRhdGVfaGVhZGVyKCkgcmVmdXNlcyBhIGZyYW1lIHNob3J0ZXIgdGhhbiBkZXYtPm1p
bl9oZWFkZXJfbGVuLg0KDQpXb3VsZCB0aGUgc2FtZSBjaGVjayBpbiB0aGUgQUZfWERQIGNvcHkg
cGF0aCBiZSByaWdodD8gSXQgd291bGQgYmUgb25lDQpjb21wYXJpc29uIGZvciBlYWNoIHBhY2tl
dCBzZW50IHRoYXQgd2F5LCBhbmQgbm8gY29zdCBmb3IgYW55b25lIGVsc2UuIElmDQpzbywgSSB3
aWxsIHdyaXRlIGFuZCB0ZXN0IGl0LCBhbmQgc2VuZCBpdCBhcyBhIG5ldyBwYXRjaCB0byB0aGUg
QUZfWERQDQptYWludGFpbmVycy4NCg0KVGhpcyByZXBseSB3YXMgd3JpdHRlbiB3aXRoIHRoZSBo
ZWxwIG9mIGFuIEFJIGFzc2lzdGFudCAoQ2xhdWRlKS4NCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL25ldGRldi8yMDI2MTIyOTIwMTgzOC40MTgtMS1zYmZtdDA2QGdtYWlsLmNvbS8NCg0K
cHctYm90OiBjcg0KDQpUaGFua3MsDQpKYW1lcw0K
