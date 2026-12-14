Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281317;
	b=ad/WUPprcSCIFK5xg2c8ADX0g6mYJsI4v2XSGtZxt/w9dE9+DHqAm39kUHhirLBNdxSh
	 gCaYFK3pWbXzEJyhYUYZB953D27SgS/o3yvyKnJNKnN6zuc3L+iDELvc4tRt1XtRQ8D/t
	 QEdTKcFw3hSZJ3/l6USYYky8lXrZ3/qFwwRTaaM1eOGTX9oTtBWUaOmdKnaIQ1nDfD83u
	 +ncvCyujQ6/pW6oh2YxevQUDjcRhgkAXQ4VEfPxJE1O8f4bPfO7BDRQG3DaYod/fVFJB/
	 7yga2xT/zrsiGEdVFXOF47OFRE9hkUlXTIQ+ps4lPE+0NGKZYRncWK1CmA6YAWtsZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281317;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:References:Subject:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=rHmnYtoK8zQk1f2znTV3Oov3BwLSnh3vmml7bI/LjV8=;
	b=F4BuYvlNFCenvwph0lpFdc2r0jSBNxqIqJYuBm5BxRelIn496nSMWtD8CLc2Ik6nksqC
	 psnPLCUbgx97AXyllmmOgRhIJYy06rpzEAYwLXTTSdpChQH4qwlSPP/k7Zm7zgtBO/Bf2
	 qZqNfFWLcAZR2bAtfS7gA5oMNRIPseGgmaYOkyijaz3EIZDT7bJ5wOhmtzsvchniIdyVn
	 MxDaoGVLj6yAXSsX7ZGGpGosWHIaZgXFAN6gsQrDGFvpEi/L9Q0dxVi/2lJrgvGJ+tT3H
	 svIfMAv5bimJv3plEly55Iv1s/v4c6AFJR83MrK4/bsPIAwWtKAWcmA+sNZnAdai/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kvasnytskyi.net;
	spf=pass smtp.mailfrom=kvasnytskyi.net;
	dkim=pass header.d=kvasnytskyi.net header.i=@kvasnytskyi.net header.a=rsa-sha256 header.s=sig1 header.b=UD2rI+6Z;
	arc=none smtp.remote-ip=57.103.72.222
Received: from outbound.ms.icloud.com (ms-2003l-snip4-1.eps.apple.com [57.103.72.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB42606A331
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 20:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB42606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kvasnytskyi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kvasnytskyi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kvasnytskyi.net header.i=@kvasnytskyi.net header.a=rsa-sha256 header.s=sig1 header.b=UD2rI+6Z
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-0 (Postfix) with ESMTPS id 2EC0618002CA;
	Mon, 14 Dec 2026 20:48:29 +0000 (UTC)
X-ICL-RepId: 01a27650-6525-7141-8f5a-c4bda79ae9ff
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kvasnytskyi.net; s=sig1; t=1797281313; x=1828817313; bh=rHmnYtoK8zQk1f2znTV3Oov3BwLSnh3vmml7bI/LjV8=; h=Message-ID:Date:MIME-Version:To:Subject:From:Content-Type:x-icloud-hme; b=UD2rI+6ZCazsdg36W8Axinu6PDDH9XPRu6Lyyw4GkyNt0CGus/zs+DI0Y2yHrVbvDNOXDTOCHlaZpQTiJsKGPEGYLzrx6P0n2dFlXbKTJsz8+cwTsc6QorJgXmnGu9DGdAobyhI2sEwrCZiEm2UAawyG0wDplyxT/D6GDRghSQ/0XzjPl6GKW8/lpVECFCxBpMfyJjG6gjNNIRI/2Mnhdir9X4WB7FydfMSHHqklbV56I3k2ngjz4gQfsachFQxDpxxiyFFz1Cd7Ajstz+9IDJXfO1LU/lXJYfF/Fjlv7h8uze+9uYBnoy6RxrCD+D64k+WQBir8dKexGxWSBc7Waw==
mail-alias-created-date: 1743450725635
Received: from [192.168.1.38] (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-0 (Postfix) with ESMTPSA id BDA731800AF6;
	Mon, 14 Dec 2026 20:48:26 +0000 (UTC)
Message-ID: <a497055d-ff49-4697-be34-c8e953406ee1@kvasnytskyi.net>
Date: Mon, 14 Dec 2026 21:48:24 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: alexei.starovoitov@gmail.com
Cc: andrii@kernel.org, bpf@vger.kernel.org, daniel@iogearbox.net,
 eddyz87@gmail.com, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 jolsa@kernel.org, martin.lau@linux.dev, memxor@gmail.com,
 mfleming@cloudflare.com, roman@kvasnytskyi.net, song@kernel.org,
 yonghong.song@linux.dev
References: <DNJSWBIYB2TT.2380X63HKL3JL@gmail.com>
Subject: Re: [PATCH bpf-next] bpf: Free LPM trie nodes in a single traversal
Content-Language: en-US
From: Roman Kvasnytskyi <roman@kvasnytskyi.net>
In-Reply-To: <DNJSWBIYB2TT.2380X63HKL3JL@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MiBTYWx0ZWRfX9TjVqI4RPeN9
 9xwdnLejBvqGSjsJKTdMnfSwzKpqwASpxpvZBnDQyGoD/mvklUrH6r/qxl2nMyEKcV0EYx1WY+d
 XUYGp6JFb3JIHyu/Z8HAcANHKGi2bwZddvYC7PADy7OtNiCPemse7UnNEhlBiR1ZidIeKP3Updi
 6CNQIAqnJND/y18ubRbD/DQjduiZAanKViaZVnNdNbQgCfd9j82S8HMADJwgxt+nEuHNLBBl1YR
 mur+0A5KxoMbPVIOjOl/FBIgHJU0Xq5aQDRug9Y3bp2gnPFuE6ptt7hIfr1zrUzInltyQlyoEMK
 uWGTFPVbbfj2ZB6U9aP2DTEaS68EoylIwiEwb9cF9c9AK7UiX+Hdq2tpJXpqwU=
X-Proofpoint-GUID: B6j3Eiw_jhVzbzNPU0snnLvL2ARrCHvb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MiBTYWx0ZWRfXx2EfYgmCptR8
 ofDh2rLTMN1YPdqZHVWK8b0wtjFN+jWhS4SI3xC2sF3DpyPM+xarAHet+S8jP8bMJ8IrraRYvJR
 /wtaL2EwUfzhGJHZHX5aCQx3dbY4ivg=
X-Authority-Info-Out: v=2.4 cv=N728hG9B c=1 sm=1 tr=0 ts=6b20561f
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=0OSefl1wAvM1iDVUJ7Ah:22
 a=O-U1rHYUKQ-qBiGzMtsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: B6j3Eiw_jhVzbzNPU0snnLvL2ARrCHvb
X-JNJ: AAAAAAABnPF6ktQ+FT02gIe1bxSlOcMgHphnZVXfGOhR3tCW9ejBMH1J7wBIo6FIWzcavj
 QtyTQrYAd7roOIBF4o5mre/WjXdhc6WQ+IcK2YAuIQEeZxQTBraa1E+GoB6/VWFLRU2vw6
 Uodi3aXAv9ygYqFkYLBPy0GdK7saqYjzN/hIa674TS+YljVdSoImRj9+uaYYZgemgKbA39
 Jq/fxPCC4kVWy8raAja2RdMUQC37Nhd5T2D817kINy5wNnNU4Emgfx+nlFiYXr+ED4SxOY
 RatnqRQtBGIFJbUaYmNjU0nl8JrnJaAOG0V/85T3MaoQ/5pRwbM5b4VtdDVonFMk47bHAB
 0SVD2ZX4tkHmtn8i7kxPRva3ngTkIGoXas8FErPlcdADQRfA3cjTF1yGykdtjY/sOwSyLS
 frsDEZ0LdCUeXO0clC3G48Kk/X2VSetkYwRHStCUfq+iBSysh5YFZRVFdQ5lcz8WhC4v0E
 ENxY2vUi4zNkTo8CEy72ym1F5214t80nt9rVWO+VZPnkHKZ8zDoDDeo8WE0/SNZ284J8QC
 M4oi/P0Qh1YaV94wdT7ZzQ+HvvOn/LzjGFDvqUJHJU+uwUMh41qX/o11oyoyc/dMP5V4ZW
 VzATL9nmu+1ehBSqoXnGWXkNGGNC6ciEWdYJCggkYfTcgdDpYW1ImSM8bk3Ca1pe9ajKjK
 /LFqUzW/GYzg8aFZUaShzelpOCb+KFyQAhVfFnsOmR0QY2CBZT+3AsWVrLJE6M8NyZ41LO
 lYAEv51Pw165Pvykt69nK2An1wLtJXaojPVbGKrCF4/PN6jtmcrhFnG5S5Da87oCMVp+yb
 PnlgZV2EMAwz7iNUabqYnhffN1Nrn0ern/by/cos2mmJNCc2cxD4vAiFHo5a/kw95MSTcG
 TNJF1ZAubBDzqbaGolu9NHmpYTZk/CVSdRH3zI6cLOJFUZHT1fwVhexz4aelWI8eZ0muQQ
 j9W28ZXfTtnYQSfnIfogRpImHERminYsJa/Ak/+tMcW6gE5KnNttHHqRWuazGvulDQIQ1T
 52hbXtOq7b5CIpTvOaKJd0kHO+rsm8Mq/D3oYJrqjg8juaWZr3qlTfraSn46CYstpgdOrf
 dz3IR8+nPASdPcE/jVZ4AS17mmBbcaxGzuJ14JZoMcyBU9xT+Hvdc5fmdEzjhMZ0DswZmw
 t0G3qqcA2gQYqzNTzVdhxIF3Q0aCtITrAV7Zx4U6jMbRNRyefDIwGf+DgDSQ61ozOGKCyT
 rbDcMcJzdMIzmqJS4LEbANdBZuuT7M1OSuXoeH1YbcbeHvb7ZNbtrCKrtEnw2b/44g6WDU
 xAgdTq9/qpXmKdHOGs4qVSrepMSpCkZgzCkKjvD42r+bjjT+OBav+0bQUQI4AsPMUf46V2
 CcuMqoT+d/Zbe66H/vvoUR4=

    > A path has at most max_prefixlen + 1 nodes,
    > so it's O(n * depth). An IPv4 trie is at most 33 nodes deep.

    Thanks for correction. I was describing the single chain case,
    but I should have stated bound in terms of both number of
    nodes and depth.

    > Pls put it through the same benchmark:

    I tried similar rotation in earlier version, but it wasn't
    the same as your diff. I'll run your version along with the original
    code and the posted patch using the same workloads, and follow up 
with the results.

