Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567464;
	b=hZcOR70yDXezdWANKSbQlTYNV3JDrREiP81rMIx6DaFvk6upOiK+uJbUjzcs/a9aSGFz
	 lqgcOszkeL9tjor5n5ztCfMEyDgkTvv3TENrx+WQQ7AD0XBkd3DrbzQzXwZpsXJeTU2cu
	 8CMvlx1n8wUPZ1sAKNroONPr5HSpfBQVuT8bVNLlzTev1RfpbhOORNvE6MYFt5KH6kH8l
	 j593iL3zaWzp3lxGHCJKSJb7FCxzIPJeMH6aL/PViy8ssyFNa+Oc5G+FrrkLJ5LIlIPzB
	 8utqmqFQJR8rDierij3C8472xKm2ftk/YUXg8T1ZyfBUwRmYAF/d66lNfySGoOTdMaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567464;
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
	bh=SeYVIOJ6TfRQFROyec0WmGn08pGetUEuqry3xB4emCg=;
	b=jI+Y1FQZ6Tac6oz6fFXKsBCqKA/Pw0crK18rvtbn3KrxvRuqqFNYYf/1UlVYAHRYM4IN
	 P5HXvZt4G3pzjGdZtZ6vnpcRf+IVIqb+pH339ssLp/VAB7yatHA+d9EGoaeCFPxFIhPm+
	 BWrDC+IPaXHWFy7T0LquA9+ZLkoGimEbkMKeDmC3FbOHOPQR0l8vSz50lwBMi2GE5PFi6
	 aZ45YXJS/EhtwkUGyvJgLi2YpTcT6FnSmcyBTY5CMbaupQjNyI6OPCEPiy8Yd0k7A5hec
	 BC20H15Dcbx8Q1I4uFRAbe3/klQVZTXkFv8mXqGMgyCsJDjCIh/rFWanPhbmEEkaW2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RpFpKbKA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.25
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011025.outbound.protection.outlook.com [52.103.39.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D95606A687
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 18:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D95606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RpFpKbKA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yu9dFpmrXu3HKnGepOHbDM1RFCg0fls0FNvXQiLL7jlOdU2OGIrQQnFr/OXyKf4/wWyskphQYt2In6X0X9Gm2lfmi1ujSvZ081RULdPt37tZUB3yZoJmPx1SWAz6IhbH6xaTpuBvh1DICZ1ZJ4kqyFDg2+zVkppM1xz4uH6ej8FZNRxuzusQWpkJ/NDdGJ5HV1F1yUxezO6VYLEbwhip3dVUlEFuf9OZPWq7TlxZCs6/a0gwbLuRaB725d3DbUJI8qjPk5jJ/GplxZraDlISZpjX4hirMNB3yHn/F4iOHez/pHy3IswWtTNAFXRNM1ZacvKX0G07SdcfeunvKnQW+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SeYVIOJ6TfRQFROyec0WmGn08pGetUEuqry3xB4emCg=;
 b=OB249OlQhJotfu4xqSGo06s5qJp9ucN0sgtUt22qLZK2UAsGGoZF+o4060hgsQRvqZ45fI0AHIThhBdFqLPiFstDP03CaPqOWSIxZOsVze0jPGJsFi5YliDE+cb0UfEEk24VXNbWM1/JBDbcAegZFRiNemw4yXeFsrDW75pQBM3LjtdMZCotRtUiQjInT3b0hLAuHzdLWAPmg8ElM44egiZG0ih+pDllZ0848VzNGCgvhU0URxzllY2OvaRPnCUiIfJtrGKksXK2jz39oxTS4rLAT0mmUiCH6kKt7rCZoLYducufIkPhVrQ9Nx5w2gAq7ho+Kf7PS08p51IxenfGWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SeYVIOJ6TfRQFROyec0WmGn08pGetUEuqry3xB4emCg=;
 b=RpFpKbKAa9/OIqT9spsMplgyFPiQB59po6z2nC3i3TjS1z83oYPhcu0qX5P3yzOWmP+hlwSCLXejUJ8UkkA6XPKWPikTZOHdknANSCmub4zGB4ZgQRlZSSWIIIeuEuZzQbDJ0e4W60a6swquVTabjutzVcJytnAibRRniV4lsQ6ygYF9ZZAxIKx0NrR3OsrrssoYSPnrzhI8DeK8UjXLpt3cl1x88Fe/DR5MNaAasFl/HoWmDwSsvQbh+EEiUZZXVgE/J93E58CDGEdWwi083psYAU0h8hFTsc5+5bcL8+cOavuK190X4pll8MNtM1dPg2y9JiowUEnG/reZXl0Ckg==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by DU0P194MB1843.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 18:04:20 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 18:04:20 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "bpf@vger.kernel.org" <bpf@vger.kernel.org>
CC: Eduard Zingerman <eddyz87@gmail.com>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Subject: Re: [BUG] bpf: loops accepted via scalar evolution have no runtime
 bound (soft lockup, unkillable task)
Thread-Topic: [BUG] bpf: loops accepted via scalar evolution have no runtime
 bound (soft lockup, unkillable task)
Thread-Index: AQHdknxFgSFexV1LuEaBxUUj4WJkzbd0WRWe
Date: Tue, 29 Dec 2026 18:04:20 +0000
Message-ID:
 <DU4P194MB29713496AC66F223B720C833A721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <DU4P194MB2971C07C8BC80D8936112D98A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
In-Reply-To:
 <DU4P194MB2971C07C8BC80D8936112D98A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|DU0P194MB1843:EE_
x-ms-publictraffictype: Email
client-request-id: 322e14de-a79e-48fc-9732-0bec003146d0
request-id: 13c213fd-98e7-4383-550a-08df65d629a2
x-ms-office365-filtering-correlation-id: 13c213fd-98e7-4383-550a-08df65d629a2
x-ms-exchange-slblob-mailprops:
 30ekHghIwFoGqEgxaY/OAvK55SjXyV7la3djdD5nzzRyr33caLcmf14U3RJ/nOCWsFYsU3JQaBYBbOv8oUCsjMWEKflikCHcpwzDHj7kSWRcnI0o2RYk+ULopcZrHLJQrQa+a4IHtFpc8Nj7N9QMyxtCzwmpHgluaIpKqOvImzSv0edyHE/T10QrDOwd6TYfDZbf+ABbgkig6l2FuUEV37fhm3aCPFonVPI/NsJyuuhS8+8LHGkZqrR4EWlds6LYfQDczZC3QPQG9FLHAz+qjE47YGnjE44ioco9ziD3J9ZMw789tHbj44LfT9f6mNj82V22A09AJyA4Wou/SklMl1/CWaq2AC6xszDPZX8NZP08OJZBK4HZqllpI+ztLCZ/YdbqlzyFzM7/JCPrZIUBU6ChvSf8KqwGBHot964+Cn8kKOKy6i5OVnbKaMYKt9jpIrVwekxAHa/hlXhwpbp9Yt4AbeLLXxnsWK9cZw3YYp531gLmJAYrWgDFuHbG6k3xC2Ub6LOghx2E6eit5uTztyAQHFwH1nw2Ho9WfpgWgkA0dGJGNurzG2jj0B7I0tordXB18lItZ/DA05xqiEzyBeRF5WI8Qqa4bmjE/nTzlRGSx+Dsdu2GWV93yy7bn6PofEuiKZCx2bDakEnGDnuwjk0bkyp4rqitNF3Hq8ufOvoPgvvv/wiBxHFvU2X7MgIwAJ7a/Q2QDpZNyPMlymQA0NKzZ7sdGWGbEKEthTTudm0LcEuGWjYJqvijQldTcXOc
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|24021099003|25010399006|55001999006|51005399006|31061999003|38102599003|12121999013|261223233016899003|8060799015|37011999003|8062599012|25031999004|19110799012|22091999003|24121999003|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?POhjmWTpC/iiRo9FhcNwe4S6rih0GhzwQvA6jA11M0TE1Y50zKCfxUcC6d2t?=
 =?us-ascii?Q?4HUlL7V6dXW2sf9b9tqffl9qBytQ653I66sol3GmFsNXnbd2EyjEO/nrCFO9?=
 =?us-ascii?Q?itWkAlA6nLebM2VegCMomi7l5upwgsFmsTfHLWubhWsJHkBARso6nkZRnfph?=
 =?us-ascii?Q?qauN1DSe3eB5waNDo8glmZJZgrD6xONTqGIrc/J12RWS5hfo0xa78wBidQnt?=
 =?us-ascii?Q?X2f6yRB7F3W990xp0MKsq1tWoH1OuTjlf7uyTLs+j0Vchr68vZz8ALEGW4KB?=
 =?us-ascii?Q?YUxuxv7tBvXzdc+AuatAJIh7KeDlgD19wGSh9V18uDjP/ttsxmnnSsEUSbIs?=
 =?us-ascii?Q?aToy3wZcDHQphcPIud28WTn11TDfcPnu+6EiaLx6cQtRFQxAXZntbY6FlgWl?=
 =?us-ascii?Q?bkviL8ODN7dJYff+KtEpU8EPqENpq2ahed1fcd/vlxsnB7wrgoiRTzOcp/aO?=
 =?us-ascii?Q?neN81u0mfT7NRI0viL9AKWK2J1mj8AVNWUjp3UU0H9P/rHpZBFlPCedz8DF+?=
 =?us-ascii?Q?LG5bu6yMsvlRKzPXu04u/LSqU/T8GSSeUkkIihq2IDGHNpRkUqTv1Q9ix/g9?=
 =?us-ascii?Q?s0lCrlq3j6gJq4ZOzWP9hQQGTSzgab+ypHXNJ4RwN/xbBZ59CRTyusDwrMYe?=
 =?us-ascii?Q?4ut4hg4ckKTgDEL4LmFnLTnJmg7e23mm0E7RhbjuH04Q2N76T5VEX2em3bx8?=
 =?us-ascii?Q?waG/6R0mZD4DQe12WNo3ftnlr0gesxThHh1i1MJooubqEYj37wYHiqRKXkh0?=
 =?us-ascii?Q?9tAhA4p96wChoh+0ObKsfqQqoF1VQzDU2i1i14m7shPR+9bUfTLSNXrEcoPF?=
 =?us-ascii?Q?oA9bC7Jy1MdeyNE8Ol+diW87O4JWW57mYvcAEd9A8OzlsgWUHRf5CpMVgqoS?=
 =?us-ascii?Q?oxzxVMutmbJ0B2vrcQc5+vef9LISBNVuIknd4GbVrPRKVKXI5oZHpOnhEzpU?=
 =?us-ascii?Q?PpMZdhObhU45EunO/B8QlUwyaZYP0nbDqLoFbBgOobrI7kinPYgHwYQbYUcR?=
 =?us-ascii?Q?VHsxKa6boxhxRb27p5v9FFkuLNwwU0M5XqlBZYMb8gE5Poe8wWgrwPbcHSsr?=
 =?us-ascii?Q?8xHpwounijb51Yx19dKhChjp5xaJMBIQXlGGUukYH5mOAiqsIvXHpCFznbom?=
 =?us-ascii?Q?gilJMHa90/qfgtym+ds95QvbKvY0X9BaN5AB4JBcy6hA1n+LCtC/R3E=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?VnBzLjF0amV705GCItOh0/hRShGR0n7PwUNgtuc6f+GPUht1wmgClDRWCSxS?=
 =?us-ascii?Q?7kFw7Ak3v5Yotv2CC0zYsSJF2W5RRgvhtJV3u1okSDSroqnVLiy3ZxkbzMpV?=
 =?us-ascii?Q?gdVrupWEg5MoQAqtuZoHVQW+go0fZ/DPzFHk6mOZMTKhrPPaSDINXOGUtvdr?=
 =?us-ascii?Q?ueo4OfME2m/ZeR0vwsOznDLQtrHz7ABS+HwBe6tOh35BaTNtdnLmU074Zhkq?=
 =?us-ascii?Q?Lf69tfKvJY/Z5+4gQYn0+T3cOnkBy1MaYpYvbBikPmvkM7xpglqaNtd7OB92?=
 =?us-ascii?Q?OZC3lv5K3d/tGk6+aR1EGJ1gvlsBLE+F36eMp8AL9wBWIdYdWXVm+ebTbdsL?=
 =?us-ascii?Q?JodyPD3WPlhUza20ew/OzRhGSv0rpMnVePPiYVW8rjlX6mCkHDW3mSk2qSg0?=
 =?us-ascii?Q?54J7eA5qN4+3YAJ5nqFvJuq8AcGH2F3z+MfbNIuhRBIFaiOFjLEu86lOZHmS?=
 =?us-ascii?Q?7bUxw6cyZ95DE5qFjfwNkYNRAJ0djrEup/lwWXquD8/9fdpn+iva2zQ5amg5?=
 =?us-ascii?Q?JhYdGkC7+OtOdDtslG/2KGRoidfOcZv139bkNlZDeEd1Fg8BtNnOYoiOFiNn?=
 =?us-ascii?Q?q4pWZkA3dGEBPtnxPpxKbZJMEOnya/vZHTn29i4TmMAIAIriRkog3Df5Bw72?=
 =?us-ascii?Q?h9zMWzNjMGw9CvZFka+8rsfxl8MzoZSouuHGMu0fR8m5SQXJi61mYpld0eGa?=
 =?us-ascii?Q?sSsvzIWA59udnxlJWGm/8n82EYKJNCNXIwxZOOUTi2J5hx1YI0Al2nFEdg4j?=
 =?us-ascii?Q?StZ7cwVmUUxyetd0rKF5ZUfjeQo/dEQV6EDkN/bOgt+ygY8lljaJdDGeC4WL?=
 =?us-ascii?Q?x+5rTTbOHjCE8p8OHw9n+64ZGqdQv5U4P0gU9yCKPF2fpX10ORet2RJurOFi?=
 =?us-ascii?Q?HfCA5YQEEb+Wy/nmCKcAxGZLycmt/npaAMCWqQUKDbOkhs+nX17ObWiVdYJx?=
 =?us-ascii?Q?sZPRYxrHI9bntMXC4WOT5g2b0SsH4lGoH/4p2shr3uT6AcZYMLsV7Z7HmSuw?=
 =?us-ascii?Q?pWJR8a9GbPRjRnAhg48k5YVqxgfuwg3M5XuFlG8LOxUDinkyq29E3tp+BUQE?=
 =?us-ascii?Q?+n2ehOsJD/50orLLoUBwhPnYEVOgQifPEn9wXa69upNRZYjcbqJ/UHO3dHKg?=
 =?us-ascii?Q?UZzYiQ/TE3p+03FYZ/VA+oS1TSQ2EWANP17JXp3uXGaVsd81SpzHV7rBmeTy?=
 =?us-ascii?Q?OOGFGLjrasUbbEMaBUxHuxeOCQjJuJNiZ5fa3XZCzNs0oOIbcaG+XuStsusG?=
 =?us-ascii?Q?b3eHBZDLcvY8LvJkFcph3Izhzxtx06XRYaGDP/dkNMzxLsqzUrSCfAT8Gpik?=
 =?us-ascii?Q?S3ZkJzetBtjpJYqBvqhvCyzcW1HbXxYp2fawCf0kRfIY2ZYbCy9ApmJKA6cv?=
 =?us-ascii?Q?2ERz0t7IT038cWAEQ0C6e/6jgBNW?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <FE0F98FE90708C419BCA77DCA60269DB@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 13c213fd-98e7-4383-550a-08df65d629a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 18:04:20.5249
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P194MB1843

One correction and one update to my report.

Correction: CAP_BPF is not enough. The program also needs CAP_PERFMON.
bpf_compute_loop_iters() in v7.4 returns no trip count unless
env->allow_uninit_stack is set. With only CAP_BPF, c912c0c963de rejects
both the single and the nested loop after 1000001 insns.

Update: scev.c is gone from master, but the reproducer behaves the same
on ec4bfec84a86 (x86-64, KASAN, QEMU) with CAP_BPF and CAP_PERFMON:

  loop at 5 has trip count 2147483647
  loop at 4 has trip count 2147483647
  processed 11 insns

  rcu: INFO: rcu_sched self-detected stall on CPU
  watchdog: BUG: soft lockup - CPU#0 stuck for 45s! [ll2:195]

It was still running 5 s after SIGKILL. flow_check_trip_counts() skips
may_goto when a loop's trip index is at most BPF_MAX_TRIPS (2^32). It
checks each loop on its own, so nested loops multiply. With only
CAP_BPF, the single loop is rejected here too, after about 60 s.

I used an AI assistant to run these tests and to draft this message.

James
