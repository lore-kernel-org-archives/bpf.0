Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356911;
	b=2bx3HGhE6DLpwzz8fZ0kOEupH00VZIOGsFHmhj9ZG+G+qGDy7o9/+EZk3m9Xtw7kLLbE
	 SMpdJR++OzrLklGOfYoOQUkOCzReMNNFSykSfQoL6ieICpf2Ow7HyhMi5YEN+6SxnKycb
	 GRxTmJKYkVHKTPf3XoZoEbU8DsAkh3dN68vUcGCtKVa8X4eVNt56Rr8dpkCjkJUIxJL6d
	 53hcYQx1PSrulkI8nc8VIEz+ZUOFqxvgS2R0pa4PisyTDHuIQd5Q1BQkB9Y0GJ4mY0m7u
	 Pty7+/+nV/OmrwQ9I0nOETNriJFejU+y+jYV95Ivw7KFl4igKPBOAEvzbP0NlwgU61w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356911;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eRZE+yoNejUMg9KvxZgugePLwlYNLFPelMOsG37+wvo=;
	b=gu8+AgxYIZmmz9AeqgeuBOJBk56tr/zD6FX5Txha+V683ybwrO2fPHOFbHHlN7MptXZ7
	 yhhCXQ5q3fN9EDsURvIr5lqDKsCCqayX4fVVM476ObdhW7GDh4vqWBMy7GESHHKnMLUzl
	 0EE2pfDyBzJkRbLMwD5LmRmGTLT0CY68m5jzx3hclUWD1DPLS29A5q64u6EFATZmquehI
	 wBNOGhbAx4mUZNaEMtSAq45ZNk+emiquEWE6nwIO32Y4bb2oI8eSfWOqlHLxbN5APn63F
	 L/oMY7vtziUk/hXsqV4E78xnFjQJ18Skhf4UnS+3Yk5qbewiYC7m3Mp6vhIfbpJOIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=oeR2mKKU;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8251B606A31D;
	Tue, 15 Dec 2026 17:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8251B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=oeR2mKKU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1797356853;
	bh=eRZE+yoNejUMg9KvxZgugePLwlYNLFPelMOsG37+wvo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oeR2mKKUurl9Gjhx/9umWC82CXIZfWXE4+OGa/MuXrVOe835JE37Y6hULy++3gDra
	 n638HQtNQaXMH0ilKoAVhz/lNYE5pCf12qhktGYfVIxuZwpCi21FpV2bcaWykcA+px
	 uJjAoS1aCEmBhS5tjcc8G6ybojF5DpwI2dW0TfpE=
Received: from [129.217.186.229] ([129.217.186.229])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BFHlSYT022150
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:47:28 +0100 (CET)
Message-ID: <2520b5f6-0e68-448f-a5c6-a505738727dc@tu-dortmund.de>
Date: Tue, 15 Dec 2026 18:47:28 +0100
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
Subject: Re: [PATCH net-next v10 0/4] veth: add Byte Queue Limits (BQL)
 support
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
        rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, j.koeppeler@tu-berlin.de,
        wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
        david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, bpf@vger.kernel.org,
        Chris Arges <carges@cloudflare.com>,
        Mike Freemon <mfreemon@cloudflare.com>,
        =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
        Breno Leitao <leitao@debian.org>, kernel-team@cloudflare.com
References: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 17:41, Simon Schippers wrote:
> This series adds BQL (Byte Queue Limits) to the veth driver, reducing
> latency by dynamically limiting in-flight packets in the ptr_ring and
> moving buffering into the qdisc where AQM algorithms can act on it.

I looked at the Gemini review [1] and I think no respin is needed:

- Patch 1, stall_thrs read per completion at step 1: these completions
  take the slow path and read the clock anyway, the consumer is slow
  then.
- Patch 4, packets instead of bytes: discussed in v8 [2].
- The Lows are very unlikely races.

[1] https://sashiko.dev/#/patchset/20261214164113.34508-1-simon.schippers%40tu-dortmund.de
[2] https://lore.kernel.org/all/c9b2b22c-3f2e-4b27-a9e7-cd179e335c6a@tu-dortmund.de/
