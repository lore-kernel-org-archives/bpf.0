Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798431599;
	b=zqZW3bjDnTYeN0GLZ4vteX0i9DwWr7nvNj0X7DspMqEIFOpmX9g+TODQY/36e96QWAWI
	 DQIqKJBuSwjyunO/8uS97hJsC3D45U2A5RWmoHU/oqCJeaesPE/feidP+496WAxlolQd2
	 ByNN2I59CSQJqeEPSig8Gx5m4agKBNV/su6sAIXlw30e5GvqCEwrua9HBT2lB+/1vVGoD
	 eTIjQl7eDqDDli0UGv2XNxatj45TjICuZioG0Bs6gWUX+S3ypGLPMna6ZSUo49TjrEKjx
	 88Hjz5tj5ASi8Pl5YiuvkrCQxO5HGB8tpxDWU+PyjuSYKeS+CGzpL4+6EU9wuMlHwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431599;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rlosLYecMgBz4tXF2bubd0HxmJHaxjuXo5BwoJvPHMM=;
	b=lLjiACOPdHYOtdL838wb5wQuLtr9izzUi8FDD3eHDGgT+wqLS2HGr58wUGxlMITs+5gB
	 EdLKu2coePIbAUZwhBM8CjO0tEGXH7aAnt15sa2gPbt1GjRrTStroHtMVL+5LtGodcaGg
	 9OHSWytwNJdk7SMlzuvV9dYqse7/cLWZ5E9Lm294u5HQUFBPigXqazDTSVqKgLHT51KLW
	 hoCm5iapACwF8Gl1qZ5LA5M3ilx3r76WH4bjcSlqcbrZ8yyRZESWAvmlxAs3jMO2eiMCE
	 8LIZ515o5NgCL7KNOPn9tOQ+jbvnesYRayeZnf/4toC+5ipPoDzKTH5T/C0XTEO373A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mNWb5LkP;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09319606A31F;
	Mon, 28 Dec 2026 04:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09319606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mNWb5LkP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798431595; x=1798690795;
	bh=rlosLYecMgBz4tXF2bubd0HxmJHaxjuXo5BwoJvPHMM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mNWb5LkPHIeTpjqPehBwOjZs/vrxbwlEbz8xPxGTz2qPU7B21eFO2JRRoaYCM7qzt
	 bI5zOFSe7qbeIXyKP84sjwIixXrSYicWdURN+MlNkQu63XanLWfVOHcTAHq2HDK0q7
	 Is7ug/wHEUHPkhdGAoGWx58Okwl87I/FPxQQDs9+enE1+8R2Ga+d18HHSXg6lgbA8F
	 2hgqhVcaVYJbmoXE20/BZ/QsE/1ReJmtv5W4Bp9lvAIsU37B/w+DbCmlmkXjRHwxFF
	 eT6RVK98EO104K1Vf3cs2NBclCYqeLVUZthPm9bmi+G7ky9w7L2Jz6Wb0dhhhpHeZk
	 AAXU7MTR5nRLQ==
Date: Mon, 28 Dec 2026 04:19:48 +0000
To: Andrea Mayer <andrea.mayer@uniroma2.it>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me, stefano.salsano@uniroma2.it, hangbin.liu@linux.dev
Subject: Re: [PATCH net v2 1/2] seg6: fix IPv6 receive state after BPF End.DT6 decapsulation
Message-ID: <bbjcaKFDdoaSisXYBE3Z53F0UiUzjt_Cmh-1_ypplX6h3vZslNlyfepjtU8ucbODaHoqBLSaOQHzerVwcExJQ0U5TuBzAZak_6B5l9PY0n4=@proton.me>
In-Reply-To: <20261228040841.314c281ea0f76e8c0f2d09c9@uniroma2.it>
References: <20261222190943.162435-1-leegun25@proton.me> <20261228040841.314c281ea0f76e8c0f2d09c9@uniroma2.it>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 548eca35f16c40aa8c3c2254118cbde449ace841
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Monday, December 28th, 2026 at 12:09, Andrea Mayer <andrea.mayer@uniroma=
2.it> wrote:

Hi Andrea,

> I can reproduce the KASAN report here without the patch, and I no longer
> see it with v2.

Thanks for the review and for reproducing the issue.

> As I see it, this patch fixes two separate issues:
>  i) the stale IP6CB causes the out-of-bounds read in the trace;
> ii) the wrong transport header can cause UDP packets to be dropped on
>     local delivery, and forwarded TCP GSO packets to be dropped
>     (SKB_BAD_GSO). With only the IP6CB reset, as in v1, the drops are
>     still there.
>
> The commit message explains the wrong transport header, but not the drops
> it causes. I think it would be worth splitting this patch in two, each on=
e
> explaining and fixing its own issue. WDYT?

Agreed. I'll split the two fixes, extend the selftest to cover the IP6CB
reset, address the remaining comments, and rebase onto the current
net/main for v3.

Thanks,
Lee
