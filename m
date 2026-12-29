Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563800;
	b=GEM7m7DVFWRrrke/IDve6f8bW7dFpiTIcRxL6KoVF/c45DEVjHIri8vwSo/aBsrbgDTK
	 4MPpEupU5etZGlV2xQrU1+UA00gSRPTWSKnY/aIvjR7CdcyoBzU6C5wtlqV5Uq7E4F/Fb
	 /3aBKbgGSoSCecA8fYcfoOaZunYDxG1gIytsJ3dKlSXimAGyo5+BEiBxaBHAYF41uPYQp
	 Iv50yZcOEOaGflpYJmAF5mSCmAnUf7Un1ZQlghox/Tbr2VNirpj0e/WgxTeOUgwq4mmUF
	 gPLRYW2jiU2Bc5/wbKZ8kPoseEPVHZmwdLRTYay1XamEFbC5ipdc48U8Qyvz12LqW4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=92+be1p5Dv9FgwVMwsiB1zUPLVVYdbZIYtrZ6DQaNr0=;
	b=KjAbIwI8ETKLUBI/gSaWey9LglXQQrefPLvUTZ3fHxq+cMwvrZI64LGlZTWmtzc5mH4z
	 7xqHToT+OtReLVx02JvhsG4y5KNt1K8vmlR/eytHQgeyJdsrdGZt279GTNuikVUv+4zDc
	 2xaaghMFF+WyrXiDXhslIl3clygv/0MDwV4LcUYF9M3m/gNw5J2Ap1fSV+cXo2/zhESEK
	 CenDe+88IIPEoqwY4NsAcVlSo9pF/0BeJMkVIB2YL9hEhD1LAUkWf1vKd6R1O4DXFAxoW
	 m2LPocLY5nJFL/fi2ZBt9pdVBURVitQfQzGMEDuE2PNNP0gyLDipf5oYoTkUpEYop4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XN0X6XP/";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D3F606A682
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D3F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XN0X6XP/
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so7636009c88.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563799; x=1799168599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=92+be1p5Dv9FgwVMwsiB1zUPLVVYdbZIYtrZ6DQaNr0=;
        b=XN0X6XP/azwGSs1zXknZkZoJXOhJkaaT3yqfDrUzBt8uEjBt0Gt+ZDFYcme8nSHEha
         qZT5Ehi00yDBSBIeRJ0ymCwu2CONxQa0TsqWqbEvqfc4m7hjX5E8QlSbN9qSKQmMlQ7A
         cxeDAm7hMIbLVZXf9ggn1yJuZUMC1TEM7TcbdeeeIcovPGUKQJkYZtuZYPXUBdHlg9JT
         NGqZZxI9C8jT23rg4YMobVFFF38bMXcBIw2tyGRD9TYacsT20sbCjffMzDU1RxWwOKII
         Q0oxksNwCeSJb7Jvy1b4ba4Ipwc+Tyds4AXA3K/V2D+mY1S/eM56vkoV1XyJPG8g0nvy
         3iOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563799; x=1799168599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92+be1p5Dv9FgwVMwsiB1zUPLVVYdbZIYtrZ6DQaNr0=;
        b=mGPOlCE1aGnr5yuUypJmrEepu36NcLuH6/MypbIepxWhYgm4Gxx7d/FHbLHzK8IGNk
         qQl5A8NdrKud0ICCAr5yV/qoH43SDOhVNbalIJYGMM0xbWl2omy0GnfdURtBsxXcxw/g
         ZOtA+kQ0LSPNAFHZMrZ7xpxIBO8Ga9S3mDoKAr1+nkhgajbjFB/qZGpnsDCzX/6T5hRD
         rOEpofpMp0ArSCW7UAQR3SBLVXWH+vOQa/cJtMoCvDHIqt+1h+p+GU/aJtVtaCTYWUpS
         kGrlNzXA4LwLC1yIt/qRXssIDJLp8Mj2dmLT4l8bHGHHcDlQLt7uJaP7ysNFl7Lp8g0W
         ww2Q==
X-Gm-Message-State: AB4q+uHmm7nshIpwIop5BK8QuDjMI5YZW+3V/xrMRu06eF+K0ONlFPZY
	rKcjqoD/cdr1CoEps/6/3Sudq0DOMWN1MwelZUslU0oTtwzaTayWp+l8
X-Gm-Gg: AZFdTZd2ISuu3eR/D7U5CAhPGhyrYtP+0hTUK2zPBUhMg/i9OS7IbV6DPs0XSgDIcsG
	MQtjOeU5wM9DHT4cEhx2RDg+n0UjsNnLRfK9YrzAtjD1GceF2tcY6RhD0QSErSoyd7Ss5y0WaGT
	z8/H9BdE1QfNgU3ojMkohbhIzatrphF80ZjuvcX0SaDeLFnNZs+/84x+fExchkCUYtJ8gOM3Ezn
	HhinkX7liJWYu+nayqOpYO8/PkVrtano1dUYxKiG/ow6gXesvSYriNdrrYgbiplyi4oxWNlt5qx
	FcffRRV99aSY0JTw2QGFhCsz3mts/K90F7UJGMhOb5ciRFW3KYGDJQ7eXxdabnUK9rFMjpqKvfL
	NaJA+FzGvMFmIxOrdwjQ6NCQCUCwnHWNTy5dHcpDaaoVDOWVQEvrEQlW1thBXfvlly71HNPfzER
	ZedlPPvDQohSN9PO9Sym10guDkvuu8elFaEdmUiwNVkLmhdNWC9lShCCO+ou+dCjGMiZi/u/XQB
	v0JdqTKYYBYoTDMhwsHQ0Yj4o0ec1XHn0cTiz/hKYyeHvkMF3TP3q7goVW6ijGGHXHAesI5XDZL
	6wvlt53ZEDHPhQ6FOxma1hZWoOlUVn5reYIIF1S8O43h78VR8KNte/dzLyOXr+CQ9MPvHOgOlBM
	Y+dos79NlMJbb
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr36384970eec.17.1798563798954;
        Tue, 29 Dec 2026 09:03:18 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm73062561eec.16.2026.12.29.09.03.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:03:18 -0800 (PST)
Message-ID: <16c3add0-e39a-4ec3-8128-aa089ff02da6@gmail.com>
Date: Tue, 29 Dec 2026 09:03:16 -0800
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
Subject: Re: [PATCH net 1/4] veth: reset a verified checksum when XDP changes
 the header length
To: Valentin D'Emmanuele <valentin@devling.xyz>, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-2-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228224107.3297441-2-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 2:41 PM, Valentin D'Emmanuele wrote:
> GRO or a NIC can mark a packet as CHECKSUM_UNNECESSARY. If an XDP program
> on veth then removes the outer header, the mark stays, and the stack
> accepts a wrong inner checksum.
> 
> Reset it when the header length changes, as bpf_skb_adjust_room() does. A
> header replaced by one of the same length goes unnoticed. Other drivers
> still have this bug [1], and so does generic XDP.
> 
> This patch was written and tested with the help of an AI coding
> assistant; I reviewed it.
> 
> Link: https://lore.kernel.org/20260721183256.6f49d6e1@kernel.org [1]
> Fixes: 948d4f214fde ("veth: Add driver XDP")
> Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
> ---
>   drivers/net/veth.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 482100bce2..9dcc723b07 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -904,6 +904,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
>   		__skb_push(skb, off);
>   	else if (off < 0)
>   		__skb_pull(skb, -off);
> +	if (off)
> +		__skb_reset_checksum_unnecessary(skb);
>

Thinking out loud, should we handle the checksum complete case in 
similar manner?
