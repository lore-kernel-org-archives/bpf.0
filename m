Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798551193;
	b=u+GrxDhB/RQaXmIJYulPpZZvn/WlYSKCWp4nx0Jq9e/AlyGtn6UBl6HBuh56uD0ScWz2
	 haB1i2+dwPp1E2nOQfZO6Lv/hA5XGRZToLSx9vWKnx4tjH/B0IWFToNH3UXAbkmf7y36z
	 FxUuJU/L9kjooNg+k47SycVBNE8RU2vzYETL41gEu2MRMrZDgDq+4XkZn3J6/S+igb3MF
	 tpLAGl3TyztCoikCi0FaFf6gSj2YlwQXOyQR+b/5TvxJtRfHzKqdE7r56db5wuxW3z0VJ
	 qyLNkr21fD+st+QGO2rH3drSnbCgAdKJn3NWOgQpPjeKsoTF1MvFBfCt/YR/ZuGZ5ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551193;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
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
	bh=E3e2J/CHK/LZhqYm0ZTWEQbDjr/gwNdA4LGFu6tRayg=;
	b=M2UVHHSt8bKTZy85oKcHlkZMkew8396zeBmZRVpaV04MPKitoI9avVGrpzeOAPeY/AJV
	 sCCSOkx5+G+M89dWjMC3pVr/uQ04dGbT1R3xQj3u560hVWpveOKF5uEXV4fsudhmNpWgv
	 vV+EWYAf1O6i/hZLItTvauNH2oTCcDXlSs7DRhXYwEy8bCWK7uYYfZ+lLrdVx439+uEvf
	 Q6vn9Sp6aZCaZ/07Hr0HSDcM/NOsfW/lQeNOG4Qhb+AVwLgTWpn0R+14575S/3FPuWqT9
	 ppsl1UwRAxrYcNvvK787m43zAeQidRNTwaGZ5WBlV2ozu3KnzdLRGyCoPwbwsaYoCSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KMBAByOc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.77
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013077.outbound.protection.outlook.com [52.103.51.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777B0606A335;
	Tue, 29 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777B0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KMBAByOc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NPGqIR5hqMT+Cp8LnWqzrGKTpgsGPrtXeao9JTNABa4fOs3r3ZbnIHv4x2+WDysiUuaDawS30tZC/Z9gwlmXd3RTIrXs3nATHs7pf5sqFp1qkGPyp03VyH71b2aXWB+530GJiyYtSijqzHVJB3/xYA5djo2byehjNnwxwt2Gr7QvQFo4zsvZXQgbAMciRAF9UB+kwQD9D9LToiiWeFAtW/dHDgf7SyRRwIZLPBKYbpRtRkYdlwFo4GbO3qo+IhA8M8z5m9rmYnWX7zQDQbmXygmfN0riImOBOxxm/TbFzIpUIVl8O79K9GvcrdYGZuPDhzflFDynH7rynEakexWOJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3e2J/CHK/LZhqYm0ZTWEQbDjr/gwNdA4LGFu6tRayg=;
 b=tz+OYkRafdDjIs8mQ6fTw/mRcToOLiTefB+aHr/L1sWPTqJJKP/AYt/utK+HSDnc34nngwjTx9CVHlyXc35qk5Vawv8pejAoRy5JNJq5nOAWyV1RI2crzvV48P0TPWhwUN5dK6EFR/NMYziAC8UK5rtHt32CSTn+/WFlV4VktXKKmJboo02f8NeEGB1MkGUCgJABWE36g4wBujiupVtU7+nu7tKXJw0vZih9BQYorIgX5vwY+cJ8+q9zwyUcvBCLzG4WP2Z7XUJ+xgF6Rk/G8CCwdf1iGHhIIgiPARAg5m3WGtAUmSWJ/bLio3sSOZeUHGFaVU3zieSSeVfJj0XkwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3e2J/CHK/LZhqYm0ZTWEQbDjr/gwNdA4LGFu6tRayg=;
 b=KMBAByOcwqCTXcc6vj0TSzSWXpUFREyd5RA5qG10wRZ/SbGBr6eI3ZEN6TthSwSWjdE+pF7s+1yKcoXY14+HBOUdShJeB3dfLC6HdFJvfmAVHDvtFub0WUk/ToTQex5H/izVB2Ho5CfOoJdJ/ddTG7P7J32PNto3dHHsHGn3tuCoJwicFTM8qEsqmdXqv0zXqO5Y9GQoCghklzh8Vt/DJ9y9VtV+4+9rANazMdl+mvpYjt2C7UzPbjiDdYcRaGYFdD8eeyYY/GMQQ2fdXI3EIKaw+qr0nzsaGjuAzo0S49uiYWAXwq+YMlqJnEuftKUnncoeGvyhCv7Y3j+lRMAJjg==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM0P194MB2928.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 13:33:10 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:33:09 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>
Subject: Re: [PATCH net] net: gro: do not inflate truesize of socket-owned
 skbs
Thread-Topic: [PATCH net] net: gro: do not inflate truesize of socket-owned
 skbs
Thread-Index: AQHdl5klrSfrI8TbOEWFV5GOkIkiXw==
Date: Tue, 29 Dec 2026 13:33:09 +0000
Message-ID:
 <DU4P194MB2971D45D6EC642B5D8AAEEA7A721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261222-gro-truesize-v1-1-614dfc9f072e@jamessawyer.co.uk>
 <179805179263.179043.13742712197042838189@kernel.org>
In-Reply-To: <179805179263.179043.13742712197042838189@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM0P194MB2928:EE_
x-ms-publictraffictype: Email
client-request-id: 6e976367-a679-4676-b1dc-8c034c8d161a
request-id: 28014191-51bf-4dd5-e17b-08df65b04794
x-ms-office365-filtering-correlation-id: 28014191-51bf-4dd5-e17b-08df65b04794
x-ms-exchange-slblob-mailprops:
 JXe7TI5Vt+wYF1Du72KGLTOOts9Bq9cVZKsqT5JgnqQa1eNTzHN7XTCCHiKPkdI/YN+llQGz5m88SdV8SIklXv6y4qslFNyYZpnGVCQD/WVYoda9pbjt1N1cdSI8uZdHr8UiZsri4Iv/eFVuqmR1JjkCpKicf2X5IyITngBU0FnAQuk3od8RWRixXWoYnYn8pMzbm2s5ZvoJpcezudJQkvgXV9Y04bg4mup8F90v8T/nkOxsMoPCe0Sg2k2n5DdbKwnllCH7UtMvLAPTXci3iqtYtLD4QUOLolSGz9KTh7DJapRsvVKrlcokfl1zLCGP7d/b8X/wYTG8XyZDq4y8syl5cEI1B1KC7vGiiwLl+7GzLk1KV3qrHIM5fyYNbRraAnIiaNpymuEkD5GJK1L3g75Xi4fl4nO47ZrSapjxbEB2sKjv6HDEv97zqkr6kd7EVz81tuqzYsdHMmuE1N58lATprN+VhMnIEJm2belGfBqv5NNFRJ01tEZbi6sm67fhQ1vRNW5FnoIBATSpTc7VPD1XAIBVSD+zVOjqh9AkF3SymtZB2Jra0d0WhfJBuQTGEw7r0jb4Lzu5lhIH6fn3pFl9KNBErEIvcGs7YS5F18oDzVcjn9Zl2i5OD5UX4CFfPAfe6tGvFCK7Sb+SO+mNNto/XKm/5WjNIg3NT6zTa8KJnU+vKROiBjRo9r3myHKMQ8scxIbxV2llMfjnYRoikP6ooTMZZBlNKlMDCcUksOo=
x-microsoft-antispam:
 BCL:0;ARA:14566002|12121999013|22091999003|261223233016899003|19110799012|38102599003|8060799015|8062599012|31061999003|15080799012|24021099003|51005399006|55001999006|37011999003|24121999003|25031999004|16051099003|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?OWtQd2pGZlo3WkM2YWxoM1Nzalk0TVdQOFpZR1QrNW5ESHFMT1JkOWlzdTds?=
 =?utf-8?B?YjNaQklyb01kMms4N2NZYnZ1Y3kySkx2MWhsZjhSQ2hDeG45UTVTRE9RWUQy?=
 =?utf-8?B?QmxrTm9xOW01bW5sUHYvcHFHMEpua05pU0ZZQ3FvdjV3aWdPNURwS09qMTBQ?=
 =?utf-8?B?aUlIMkJmUmwrZy9TRC9tNEsyR3NOR2w0TUdkOGZKZ3ZxV3hTVnZidE50QW55?=
 =?utf-8?B?dmNDcEltZnRXTmtZN0htYXRzZ1A0L0pEdEJvTTlFWUd2ZmNxbE1JaDBvVDJj?=
 =?utf-8?B?UEo2NHlBTlI2cnNadWZTRzZTVkhQR2plNlF2aFQwSnhIdExlZVcwQXJoSGZu?=
 =?utf-8?B?Y01UbHI4QnpTMjNzRlMxVnVaN08wNUQvdk5nTFVlam9mdUdITE1IR1A3TlVW?=
 =?utf-8?B?b2h6UW9DbDZMYWhab2tOWXE2d0EzQVlWN1BXMDU1akx3Vk4yWXlPeStaOXZa?=
 =?utf-8?B?WG0xWGZJSmNuNURaYkhCdkpjd1NNTm1ITGJONVR0d1ljYmNDSDNxZzNlQ3dw?=
 =?utf-8?B?OVBHaXR6NEdYYlRKbDdBNWVCRDlrcjVpOGR6ZERzQkNlcm5QdXgxRTJTQWZ1?=
 =?utf-8?B?WElVWXIrVDBPMXArVDhlYkdoWGpDVTgrZmdMZXFnVlhRcSswMjNDM1BaSklR?=
 =?utf-8?B?b1VYdDB0V2luUG5KQjNHVGFUUlkwTkpMTUZoaE1JbDBLQWpxUU9tdWVFdm1E?=
 =?utf-8?B?RXZkVnpYMFIvcEUvSktPbWo1alJWU0x4T0huR1ZWQkVBbmF4OFFSUmw4dWM4?=
 =?utf-8?B?M3VOdUFCWnF5S2txTmVnWGlwOWNOdjlSRlQwaDRsQXpEMGljQmFGTTJLYzFL?=
 =?utf-8?B?dkVsUFFFalBXVzkvOVBQejNFekY1M21pdmJGTkhWZTUxZXJQU0JxYVQzbWU2?=
 =?utf-8?B?Ti9KbTdrT2xRNVp5MmI5WU5NQk5sanlrNDJUT3VOem5kdU5EZ3FUVkhrZ1RE?=
 =?utf-8?B?VXkzbkVJUEtHbkhxK0dPdGpmeXRnZXFrZlBSWjJtOCsxREZvY1NTK052YnVu?=
 =?utf-8?B?L1dScUJqeFU0MzhBT0RwU0x1VXJYL2szT3hTd0hhemJWQUp3YXpHcklNVEVY?=
 =?utf-8?B?SmNJSnJLT1hzQUtnQTFrOUE4UFhTczVIcHphWDlJeEI1M05DaU9aNW1VTHdl?=
 =?utf-8?B?VHJkallZUVE5SUp6aTczQ1J0TFN3VWhDQlp4NG5yWHNGMVdULytVYzBUL1Qr?=
 =?utf-8?B?enF5WE5ZT3EwTHg5WHhpTzN0dWJERmhjbTZkV3RoU3VkcmZkTTZvZ0JxVFV1?=
 =?utf-8?B?L2QzcVFaN1lMc1dnRW9kS3J1VlJSWUlkaCtramRId1RkZ1duU3AyYnQ5SWdI?=
 =?utf-8?B?Y0RvcS9GZUJldlhVd1Eva3R5bTBMT3NHNzFuTVZGTzQrNHM4emgwZzA2M0E2?=
 =?utf-8?B?V2RaOFlNK2ZndXFLTWZBNytnMDBBdThSalc5VHQxV3JUMWF6Wkp5c1lENFJm?=
 =?utf-8?B?ekVNYTY5UTdWdVFBZndmRzlHSVhwVks2aTZOZDlOOUpqNHpUUzlHWmtjbURj?=
 =?utf-8?B?ak5sVlBVeDBxRHJsT1JUbTh1a3dzUmlRVkV3cEFCM2VheUZNd3hwTzVUODRU?=
 =?utf-8?Q?8E6OJYCJDNPSftoE3279ivpdLLU/GexzVUhKMeYewoXT4x?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eTFyVUZENG1VRUUyM0F6RE85WGs3eGYrZGdKdDY1MDI1bHFLUEtjczZCanAy?=
 =?utf-8?B?NGZ3NmFUaEFMaFgwVzU4SkdtYmdpQW15WWd6RzlpWnVMRnd1WDRmclZNOVE5?=
 =?utf-8?B?L0p0akQ5MzVSUHZFdUdCbGV5UDRCTVc3Z3ZiMzBrWnRGZzJZUTJyMnJkS0dY?=
 =?utf-8?B?dkQ3Vnk0RVkyTy9GZnU3R0ZYUVZJRGp1TXUwdy9INEkvamxPcGZBUWlGZ3NM?=
 =?utf-8?B?SjRyRVY1N0VjMWZpNjdaNUZ5TVdVMmgwOXRXZDJGYjRIMFlmVGhYbVpEeGpj?=
 =?utf-8?B?N0EveGR0amN2UHQwdjFlaEM0UW9YMDY1RFdTMXNxSm9XeEEwQjh0VTJYbmNH?=
 =?utf-8?B?SDFnbmRvckdGY1Z3OXQ0RXI5ckVjNEZWTlJITTJhYnYwaWVaKzFkcW9NYkgw?=
 =?utf-8?B?MXJCZmJzRVJsSi9CZSszN3NPSFJ4Yk9BNzJtR1VVU1o1YkdURWFxVThXZEM5?=
 =?utf-8?B?QThSUm5hWEU0cHlmdmJDMFYveHc3UGhvRmdIb3FBc2F6WmY3ZDJ2Yng2blJR?=
 =?utf-8?B?bXBQelVVVTFvUUtKTnV1bHMrSFpIbVB4UkdDRWRlU3BPampsdU1odk5KaGM4?=
 =?utf-8?B?NUoyKzJoU0s0QndGdFdQYlVJVEp2QXhKMDA0VmpiOERISlAvT3Fxb2xOWHNE?=
 =?utf-8?B?WjAxRXRNWTNjVkpKQStEemJpQ0g2SjdHNXRmRytvcDd1QUtHTklVN1ZzcFBw?=
 =?utf-8?B?dCt3cW9IYlpvK2RXNmp2SHlLbm9PK0NkODQ4bG1admMzUnNlNURpVTNWdEdL?=
 =?utf-8?B?RkFjRWdvM2taMjZPK3lJVFYxMmVXY0Zpdk5YR09sUlFCMzlWSnJHUEM5aitR?=
 =?utf-8?B?QitRNDB0bmVKdGdUWTRady9WOFdOYk5CWGMrZElyWDBnd0pvQy9XU2ZkN0V4?=
 =?utf-8?B?ZElwMm1YT090OUFremY3eEVPQlAxRjdtRk5KY25MOC9rckJBdXNDZDBTVWdx?=
 =?utf-8?B?SSs2RXhmRWNyRWNOeDkvZ2JRclhlWEhtczB4cHVHQkM2TmJ0dWUzeXhQMHA3?=
 =?utf-8?B?Z2VFR3oveU9YQm4vR2dhSFlLQzdCd2tZd3lYNlpPU0ZraXdHQWFxVlZ4c3V5?=
 =?utf-8?B?SHpua2VlbjR3ZkhVUmx6RXhPLzlWVk1kTlFJSFhSbThmVEhIYU5ZeDlzWVpO?=
 =?utf-8?B?dG9GRmE4b2J6eUJxWFFqa0JaWVlVNWxlK0k0YXNOQU5sb1NkMUJROFBxMWdw?=
 =?utf-8?B?RjdYSEdxWno2UXBWYlBxWWF2VHJHd2JqOGYrc2dYTTZzakZoVUZhQ1lxemRj?=
 =?utf-8?B?bWhSZUhRTTJpckRPUGREc3pMZnFHbDhMam5jSkd2RDZ3d0xQWm92S1RWb3pH?=
 =?utf-8?B?WllsTUxkcHRFTjFkSnMrUTFjMmFoTDhrNVU4ZjBNVDNWY1dwZnlHVFJVK3FG?=
 =?utf-8?B?dTRHK0paam51U2FlSXk4SE9Sc0hyRlp0aUFZQVR3ZlJnMlpNSjhtSDV5UDBr?=
 =?utf-8?B?ZlNEWDZDcGkrdEw3RmVlOWd3M3pBbHVEbEdjZU5EaklSV1plVVR3MkNZZklY?=
 =?utf-8?B?dE5DWW5Rdy9DMzVSeTFVejE0am91eVhnbjBDNE9WVG15bVRRUzVoeTQrSWV5?=
 =?utf-8?B?TGc1ZmtTNTh5UzJzUW41N3B1K2NacTdqeG0vUVFJZVg4MHR6bUtKcDNlemVT?=
 =?utf-8?B?Q29aQ2dFOERDUkVRQk5RRmRVTmJTbTVmVlBNVlBXUno2SnhCSXZ2NmRuNlFy?=
 =?utf-8?B?NjFRL3J5dzBtQUFPc29UdzJJbXFsdXU4MEkwYWNSbGs4RVpZV1NmU0E0Qitu?=
 =?utf-8?B?Z0cveEZpV3B5NWMrVWRVbzNjd2hJTWp3QitUbHprMjF5TVVodmE3ZHNBNXl4?=
 =?utf-8?B?eVE5R0hWcGo3emZnQXNjNTU0d3Z2R05VcVBqN1ArVUxLTTN4SU5YTjE5V1B1?=
 =?utf-8?Q?2qsRnp4Lvw2JS?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <25DACDBDB6A53F40BB8DB730FB968665@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 28014191-51bf-4dd5-e17b-08df65b04794
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:33:09.9049
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P194MB2928

T24gV2VkLCAyMyBEZWMgMjAyNiAxODo0OTo1MiArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6DQo+IFdvdWxkIGl0IG1ha2Ugc2Vuc2UgdG8gYWxzbyB0YWtlIHRoZSBt
ZXJnZSBwYXRoIHdoZW4NCj4gc2tiLT50cnVlc2l6ZSAtIG5ld190cnVlc2l6ZSBpcyBsZXNzIHRo
YW4gbGVuLCBpbiBsaW5lIHdpdGggd2hhdA0KPiBza2JfdHJ5X2NvYWxlc2NlKCkgZXhwZWN0cz8N
Cg0KWWVzLCB0aGlzIGlzIHZhbGlkLiBUaGUgY2hlY2sgaW4gdjEgb25seSBwcmV2ZW50cyB0aGUg
d3JhcC4gVGhlDQphZ2dyZWdhdGUgY2FuIHN0aWxsIGJlIGNoYXJnZWQgbGVzcyB0aGFuIHRoZSBw
YXlsb2FkIGl0IHJlY2VpdmVzLCBzbyB0aGUNCmNoYW5nZWxvZyBpcyB3cm9uZyB0byBzYXkgdGhh
dCBpdHMgdHJ1ZXNpemUgc3RheXMgYWNjdXJhdGUuDQoNCnYyIHdpbGwgdGFrZSB0aGUgbWVyZ2Ug
cGF0aCB3aGVuIHNrYi0+dHJ1ZXNpemUgPCBuZXdfdHJ1ZXNpemUgKyBsZW4uDQpUaGlzIGlzIGZy
b20gcmVhZGluZyB0aGUgY29kZS4gSSB3aWxsIHRlc3QgdGhhdCBjYXNlIGJlZm9yZSBJIHNlbmQg
djIuDQoNCkFuIEFJIGFzc2lzdGFudCAoQ2xhdWRlKSBoZWxwZWQgd2l0aCB0aGUgYW5hbHlzaXMg
YW5kIHRoaXMgbWFpbC4NCg0KVGhhbmtzLA0KSmFtZXMNCg0KcHctYm90OiBjcg0K
