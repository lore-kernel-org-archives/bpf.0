Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502183;
	b=ytGHQTNO4UjDVHg2dUHRaLD9lWyywmARVN0FhvZCRYgelk0p7zEAk/bceCc4VHbxip5F
	 vu7eDuofhTqvA+cs/SXOteoFO1KSxqqeClAwGBcGYwxLrSmVZAmcmHyY5+vx51s0oBOj8
	 RwKlKO49p1DU6rCvBc36XVCEyaXjbeLKSy9OnB+bO2Ox73orlPlj/7ddUEvHurr3RcxlN
	 V5NuSa0ap/sjOBUM4PCMa2bLi8NuQGUR0hhmuCzOZgXfRCyzK/nADdp7UKU0PhH4MI97l
	 IvxN5Jmp+kM1vuX88dhcGCmpW348EUzZ2Rj7yvdg52Z33W0pbJeoWM7iXE7IYoHdkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YAhIUvM6XFTTvflaoqJwfk6/614RbmnowcIHD9Ckra8=;
	b=NBX2kDoyX4As45CS/ak1UV2Q8HMS/BGnSrOBeFMeDsRsGLJ5/duLdRxCEewIhL1EvjQR
	 f+6/xHt4rb7avcfFvc/TuNspI3UX9qvif7LYm0SF4ODVw4oOv6gsQXRGuJ/hFvZbG8htv
	 5/ote/hz8eAZMug6oFSwtMVgqtIUMImHJdZWZa6EBzvs/5Zln300aA6TRxCbcWCdWVUYA
	 5uQR8mjESwoKXCDA3EZp9D0PxXOUHUggErYv1GwCiOZbL/7+h+G2Ui915+Wds1wZP7ry5
	 gqViyUMhNJjmDKEt0FZ7Gb51rwr1jaMHT4rdxsx1WXnFRCaQgPZ8bckzlmiwPQgP3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHMQYnV5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC3F606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 23:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHMQYnV5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso8734205e9.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 15:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502181; x=1799106981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YAhIUvM6XFTTvflaoqJwfk6/614RbmnowcIHD9Ckra8=;
        b=oHMQYnV5WxVgoxGYO+vWbxSRnfo5iVIIEtTzsBqaWs6Xgpi71esKA1rH9AZGXwCT59
         Y5/EILzvSlC6NJH0aohCKUrtw6isTjaURNUJ2jd3q0sXZkG2BkzUubnJYc/vrZEahabS
         TFMHr4N3QR5aUCYFsViH1E890eBw3fD/MKbeO0ngCJCp+k/pfU+LFlz7zm9JKVALfNfC
         V0mvqRTqDQy4hrFwsx6p2aJHv2xzgzCnBFaa0WbLtaEmBYjvRl7v/GBp3GYsekPpziSS
         hC25/RO+8A1rhLNxWqRLmKLFRIeEhlC+OChr7UHiAgaBG2aldKiuFrfQuYmBvaX1zPiA
         Qk8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502181; x=1799106981;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAhIUvM6XFTTvflaoqJwfk6/614RbmnowcIHD9Ckra8=;
        b=h4Z+MGwwRmLE+1rJ2ELH6ksZZexVmniXm+f8zDeVOmJ9LO0hcFlfuXET6NHN9+WFbp
         dlmbZSXJ/BE1JdPD1CklYoPAh/FIY5AGbC0E7F/NRk2nnvgRLwiZohG5RSxDrkBBS/Z8
         KjLkYzEqj21H8SEw3+KVsefSVao56+HW6RfAtCJgXl9VaikATnU/GmgbgLFQMaGe41+R
         RnpA8iSUXxwFRX6SIwTiz8YaA4w+yTEFshDOy1g3yO8ocZS/yUNIg3TI0kmEukvsHp1x
         CDe8E9YBkIs3mWVAZz8k7WgoqyEISFzdOdZb+rfISgkI016OAN782cNY/ykgFOL0uSw5
         Mk9g==
X-Gm-Message-State: AB4q+uHMr0wc6ZPMQ7vIHEpKbk01Es0wLLdMRhalKO+ME//DRNfdDFRo
	6PbHkOYxsfRWXs+ROyU5aHEegz01vYFaVbgXoWWL2gy9PhPOc+dNaIz9
X-Gm-Gg: AZFdTZfpxhlnDrkg+LsBQ34jJv+PgSE7ZomQDubci/cxkfiFLugMkLQgfnioUNNHy3G
	+0mcApugohNc33uHRoprxLru6AfXiIytGLZhifeBi9DVk1ofw8CV8FKTxmucws62LhR+qOAfjqV
	xfPZcMfa7Q5IIGF2sykTT/cLhEBFoGmGZoCdoUF4cEKWFz/eXEQvMdNS2O3MQP0CCTQ7JEdlUPv
	7g92q7HIq6cXB9ji5ox+0mwvaDz5MwxVWLyO4BlDo/yW7oxuB03HoktM8Pp7ZLYiHPv89zLDhwQ
	6Vru6g76vJmLewR28tI+Sw/ecf7P6iczj/ASOpLGgFWzhFvmYTwBGXLuAlLALA9D9TTV/woEjhF
	HN/Ob6VZxEctX8MyhNXHlD+w0O/gJphb6p+8C69vtN9X0/+e0MArsqBNb2VLFp9+b8+z+rq3Pdc
	asXMJB88xL64G9ZdpuGXJydVrydkOluEkA+0FJIRtyzQygvT02RDzbcPCp3IbKKIh+nsXIPMU3h
	Xt4eRoTkK/Ryu5ZqogedlCrwiah50N38Ea78k5K3Exmxfn/RhPyZFFTLnGaT1eNyI34pg0Z2V9p
	MN+B2vWkuARbjVCUNPHvvOlYiaDDW5cWLePEa5sL/JVIYZ1BlEjmPiRRBnBSuWpBVPDFcGg8D7k
	nidAQ92mCsh5to7z2te2Ra8cdyJwtbmYIjexmspFHckdVxvBc2eFq6rnDBlt8YiwAAZ9qD4CkDZ
	iIQwWc3Pr29CLJia0bp7k22wAEHWQiLcOaUyFlWMMfeAJhMHMXzZufrCZuII8IPy8gkbwsIi/Sm
	Cw=
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr347193425e9.14.1798502181132;
        Mon, 28 Dec 2026 15:56:21 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-39a3-4045-ad43-8046.ipv6.o2.cz. [2a00:1028:8388:a84e:39a3:4045:ad43:8046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm753481595e9.4.2026.12.28.15.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 15:56:20 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Utku Erol <utkuerol71@gmail.com>
Cc: bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: Re: [PATCH bpf v2 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 00:56:19 +0100
Message-ID: <20261228235619.48925-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228231150.734223-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com> <20261228231150.734223-1-utkuerol71@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 02:11:48AM +0300, Utku Erol wrote:
> The patches were tested under QEMU only, not on
> powerpc32 hardware.

Hi Utku,

I tested both patches on powerpc32 hardware, a Turris 1.1 router with a
P2020 CPU (e500v2) and Linux 6.18.68.

The merging also breaks real programs. The verifier often puts a zero
extension (w0 = w0) behind a 32-bit move, and the JIT then drops the move.
It is the second case in your list. In OpenWrt, the BPF program of unetd
that lowers the MSS of TCP connections does nothing because of it, and
tcp_in_udp_tc writes wrong checksums. With patch 1, both give the same
results as in the interpreter.

The shift_counts test from jit_insns fails without patch 2 and passes with
it. I built it as a small standalone program.

There is also a series by Lukas Stockner that keeps the merging and fixes
it: https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/

Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
