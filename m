Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102193;
	b=5Hj0JJ4H2bgNeTbHeBoOu7EHhZ5WBA1MKtBHnfw2xxfMId0kis1DjkTTFv77dA1pxSJk
	 5jRPJdlr3ICN+nH6oLsWlbmgSUi3s3IzG0X3kg02q8xtejV2Ql3NakDRB58q42xvCeWTN
	 nQi2zUFbkv/H8VaCzRNoYdRd9gLQOAIVLMM158KqdIeuYHTWgCA4wODrQLrh2omSijDeb
	 cvLj6MifHh3Bh9Axx2Q7muqr9KbR1UFeel1qaYcEKFNcfhsxWaORjK6OtUF8IQK99bwqj
	 BxFQRAnBY2rxlZebDDRWimGCOL9HU2LBVbUo8Nph/SZHOlEib5xPmBMH1gmaqZedCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
	b=C1ylgE2pAhO/Fh0G5YilVizJRhkGFLAhjN+ZFJrvS7nkG26VZyJMgdgq3HKAeCO6On0n
	 NIrsgmUcGB6QEh2C4kEYcasVdGsOAHyFaL42ZhbgyOVfEvUCGxFcCiLHTwSigUvk0wJS8
	 0Q+vK90FA9BVgHtDl4rCEPu5KDlK+zBRac8kCej0SfdQtABfmWBruQNUzqqacJGdVO7hV
	 57PgHjctBr7qmBE9hQOEzbfK+heCow2OJHCg9n/YGdVbMKECPxhHL+QD6Obgr8I74gg8B
	 4yoFKriWamDcT1Q6HB7fyU3QZ+7te9YDCb0YP8gJ0jIzvkdNBgGUg8/RBeFLQEaud2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9bJmk6r;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151F4606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 151F4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9bJmk6r
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so5589697b3a.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 21:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102192; x=1796706992; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
        b=j9bJmk6rtvqjA48HDyxtQDZHDCGx2ls0qz0NksqlD8mebXrimlzfQ85Vw5SVGAQyQ1
         G0Vin8yM29q3nfcStBIVcOoUNEsTJM8l1ZzVrZQg0O8fA+PflUl5CS/DZeku8N5lEwfD
         4ebD/5Jm12Bfgl5QYbxEvkaMgYMGU4J4M7pq0Qsgt0NO5gf9OJC33NtwcStu3QJEzBlC
         Xadd8stTJY2nICaoROEm1o6k4OlCS3bL8+eQR7hv7u7SNhHqlBeWu8q323P5Hrcm2GLA
         UnUcThSNMhXhQsbtS6iX1MpmnHZ9JxdC3Y0w42remeG8EIdkGTLvWS/yZQ8LnI7Ky4Jv
         EGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102192; x=1796706992;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
        b=1WbN2sSFA/GNw5rXsewGaIZj01GVf3C1w4ifJBzJHNvQOMkAJGPHsyoH3jolKY908v
         WWsxyokmJOPmPNdw9ZDEypR0uYVcPpDczdpmDFEFkgACxu+nDNGH+nRuStFL/3Il7PTe
         5Egu1UBf11MYwhFhPYQjSygVdDtytbQeXvovpUUrGZVsjh5+THmrqhecrw34iwF3il1i
         4I7boIgJBogFjRqTRfOkoMi1jNKGPC4xrBHXRnXnRBQ1x0vwVk3jiS3zWBl/p9PGjhfe
         +px4DivMoMe5ltzOskdW+LI+zhD0e4wzTRCZoZiqTJLLy8M6E2W+wNI1gjdt/RbJrILt
         iLgA==
X-Forwarded-Encrypted: i=1; AL+hErF0RjBbTM4JNlCL1e7lFw1cTs8CUbiI+I1yZiaa3jSEWMJbREHrX+9+nnqR08ee/YwSsHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ffQA1a+NSjhpp0ESpTEnW1ifAO7qRzdbvgGdkbycyt7yE4Jj/
	ReuAvgox5WjAHX+0dBq8arDNNssBh6H1X757aX9IW53FIUvPjVN3/ESwE1Bfvg==
X-Gm-Gg: AZFdTZeCpUN0/1TcCdqLg71RPlYnxiYxrS2j8Qe0jhsq0ysaciSnnL3tUii6h01RLD+
	jjs1a6MA3SOcCkywo8HTaunyJZEUxhtk3XAo2jCexwPRySSwpLWwQd/IscigbH26yT910V/DTYg
	5DLbv1iQi6QLPh+O9ktk3cd/a62qtLb2q1rqqgglfusqKiqEkbQa5gNlmIouVW3KID6xqB1Lxqx
	G6XD3PMUT5JLTkvvkpM16nkrAHuRhD/hhgJ9FuCHpvQQKt5K2AMGQwhPilZKp48FLnHVV+dT9BC
	/B0vk8kfovNWqtoK7m+cQ8AH94OhjJkMYCUb0h/E//0xLhxcqlx8VoTBewjYB/Lf26bKoDitdb+
	d58a3mIEez+yFvmEZZZJyKbSyVLSKEWv5Dh+CNvw6fSCVPCuTAWudTvsWPiDUdIeIPWhPKJ5Pql
	31lca/HSotopR6Sfq5wLJ5HL2WGcATRrzi/NVEEOWzPzWzwaSc60WlkK6dnZG+U2OEWQ/hpxMDg
	CoBp7pUX8Z3JjwX3MF4PbS26OS4WyW19kSezsenia4/FVUsOp0Qhe9i0XBcLlpbdFeQ6rezpAZn
	kTutR26j4o99SVGchddX3zYfEkz6WzSP3tXif8rYVAS9E8mQSQ+DCzrXUn91nUg5uE34412z4Nc
	FHTes76pmrwNpFKKGNw9PlQ93t86kizxe+9aOJmjkgAlRLPZEocUfleWg
X-Received: by 2002:a05:6a00:2e14:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8c87ce317a2mr35397989b3a.35.1796102192042;
        Mon, 30 Nov 2026 21:16:32 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm6314120b3a.46.2026.11.30.21.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:16:31 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 05:16:31 +0000
Message-Id: <DN9537NXMM11.13Y9QB9S3EIL4@gmail.com>
Subject: Re: [PATCH bpf v4 1/2] bpf: bound arena allocations to the user VMA
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <fadouse@pm.me>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-1-d542d1233623@pm.me>
References: <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-0-d542d1233623@pm.me> <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-1-d542d1233623@pm.me>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 22, 2026 at 04:35 AM YanXin Li via B4 Relay <devnull+fadouse.pm.me@kernel.org> wrote:
> An arena map initializes its free range tree to max_entries pages. When
> map_extra is zero, the first mmap() may cover fewer pages. Fixed-address
> allocations are bounded by the VMA size, but automatic allocations use

Already fixed differently.

pw-bot: cr
