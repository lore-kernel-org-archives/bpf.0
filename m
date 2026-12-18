Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585273;
	b=uQkCIkOwqE37VK3pKad9QozDSpvD4gyXE0uNvsTUbC5d2mPV8J5vnNK2joQJfpNFjWbB
	 W+zdsztWyvCwr6nI38jd8Fsr7GC120PPrarh803gVw3PCEFoYLQtokfxzUD40l/9awtQP
	 H0wad2vb3gfg/sX8NAW/RnZMT8GezrY1qto8VY8wd7FttskNq8V8Xrsz/5KYVQ8wKe+WP
	 n7Wi9jCKABmfkfV52JXJFHpeaS7Ny9+aJVSopLs/ywrQMpOwr8Jsr4F92dS0D9W3hF6SD
	 LHOlTFuFFe8gm8o4DmY76y6WiRlU8ZNKKD6+RRjVcbsfFcvy37dKgG/PPhEfsAY2uZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585273;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DaApFclEvloFL8Pt4GxnE0vhwx7WdcmVUya1EyN2EEU=;
	b=TAqaTDhvsKRwaQ83J0yy06EjzNyl5A5PjVR5zH9mnn6wJCtB0LOjoIXY6XuMwePDYq08
	 s9F84UDM2/bLLxi2QMCuCGEN59BZ81m9nR1+MJVn4wX4kCdl8QktNBbycubItXI49jDDf
	 X7wPEKkANlqmfP2YSQ7R8U7C1wcWoD6U8K6fDn9X74dd8HygpfGD8njXDWeOIMzo18Aqc
	 iGD7HxvGn6b4LXpWMinK2j3FcTEixMYlV/7JIJZMB8dwLPZhuyrxqiJkNcekjVYHa9YuP
	 rbNZd8zGS3WhKd+aXP7HAwUBBNvTOH/8f6xEVqvWtokB2DthVHstxN6ycd9SeVPAyvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b="D/upkFSb";
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA8A606A32D;
	Fri, 18 Dec 2026 09:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=D/upkFSb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1797585223;
	bh=DaApFclEvloFL8Pt4GxnE0vhwx7WdcmVUya1EyN2EEU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=D/upkFSbFVuuCXRzvTjrMu1PHguB+Wjo3ADsh0Xaq/sF6svDq8BYB2zNNYGCuem6y
	 zL1cc09/zr/K7coQMmY8v+LD6/3ifX35AhvOaY90adDEuZoU6h0NOjex4udest91EF
	 ldDkEWwY17bM+pp+CT7NPu1f+EYqqdJ1e+vKU6AY=
Received: from [129.217.186.221] ([129.217.186.221])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BI9DfTv018580
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:13:42 +0100 (CET)
Message-ID: <0ff99d6f-7be1-4f3b-ba5e-00540d501ee4@tu-dortmund.de>
Date: Fri, 18 Dec 2026 10:13:41 +0100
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
Subject: Re: [PATCH net-next 0/3] veth: recover a stalled TXQ with
 dev_watchdog
To: Jesper Dangaard Brouer <hawk@kernel.org>, netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
        tianyi.gao@linux.dev, jhs@mojatatu.com, jiri@resnulli.us,
        willemb@google.com, ast@kernel.org, daniel@iogearbox.net,
        john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org,
        kernel-team@cloudflare.com, j.koeppeler@tu-berlin.de,
        toshiaki.makita1@gmail.com, mkroemeke@cloudflare.com,
        matt@readmodwrite.com, alex.austin@amd.com, andy.moreton@amd.com,
        linux-net-drivers@amd.com
References: <20261217225712.4006907-1-hawk@kernel.org>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <20261217225712.4006907-1-hawk@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 23:57, Jesper Dangaard Brouer wrote:
> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
> ptr_ring to reduce TX drops"), veth stops the TXQ when the peer
> ptr_ring is full, and only the peer NAPI wakes it again. If a race
> loses the NAPI wakeup, the TXQ stays stopped for good. veth has no
> ndo_tx_timeout, so nothing recovers the queue, and nothing is logged.

Nice find in patch 1/3. Hopefully the watchdog never fires, now that
all those fixes are in :)

For the series:

Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
