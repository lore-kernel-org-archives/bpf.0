Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885618;
	b=E56yhe5VJYqb1GBV9UbFjK95udOvr9myPsCvRFmbyZOxbraqq3lmmoDd1gzqcnvjqFCB
	 Ij/Ikd4n2J5fhIAHk8pv66TB8HrYkf1JyzP0WUzwzkuroOkxov4TjpK5KT3/3h8v2iT7v
	 Rpswpw0O4sf2GqqjCjyt7nm1Rb1WviTYSj86jwvDin8kQ8HuUhc5fNYGD2dTqRHFle5Fd
	 z+dLCoKVZstqU/TR5b+fCaLTbk+fdrljgVzSUwG1evEgzPk3HHi2TjE8mSbIU7hPCCgOO
	 ve7DCpxRLyaPyFveW+kAItlZEa1tfQ90tPZt00ELvQwdZaZLVFyIAivtrGAXMzH+d/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885618;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4B4CAJ3wvxyB6sEOgUVevgnsw2uE8rjo8iCR28262vM=;
	b=m7L/ubgmdMc8oCtrQgV+lk48cNNQfgRyasgMBCEKoZjo53S/KBwH79V+jD92+tNw3HoZ
	 5BmMTP8d/E3e3J5j7X2v8lXFDQpOg1+HrzVgkyYDTwQAD6n0UT2frSQ+bwhu0W9adP+55
	 nAbVdArBBbFbkiju3QllsrZRskyZ0i+2TqDoMx05mVQUJ6MN746MTSEekKaXS3jfy5E9O
	 TlgG/zDO5+bb6FREyQUZ4QA/6r17qBP3Vpzi/7GFsebJLXG3nbSU1GN4X+hlKXARUR7r9
	 aJQCQczSZPZrAkhsKg27a8d9yJTn8Uo+y+RzPe8AzFkDVZqAfnL+mjwv4B0cE5CHbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="YH9mUEG/";
	arc=none smtp.remote-ip=91.218.175.135
Received: from mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFC1606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 06:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBFC1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YH9mUEG/
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4B4CAJ3wvxyB6sEOgUVevgnsw2uE8rjo8iCR28262vM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796885615; v=1; x=1797490415;
 b=YH9mUEG/ZsB7lY+fXe4N2hI5M0R61Trcs9MTAM4dBJh5WmRUB337Mr+vVlpdyU6H9FZ4alEo
 hASv43M1QkGw/TQL7woCmBOnFovQRg3HHLHzOnFv8uv0hfsAeaHwlTZDrYSwSE52c/wlGVFtGlE
 nMzwtTTWuVcMpBSwD8hikuOM=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 34796c2e8eb44c7c;
	Thu, 10 Dec 2026 06:53:35 +0000
X-Mizu-Trace-ID: 34796c2e8eb44c7c
X-Migadu-Flow: FLOW_OUT
Message-ID: <67a3491d-9bc5-4c41-b122-57fffb304ace@linux.dev>
Date: Thu, 10 Dec 2026 14:53:17 +0800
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
Subject: Re: [PATCH bpf v3] bpf: check and set TCP congestion control from the
 same name
To: Paul Moses <p@1g4.org>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 martin.lau@linux.dev, ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org
References: <20261210063056.3804754-1-p@1g4.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261210063056.3804754-1-p@1g4.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 2:31 PM, Paul Moses wrote:
> sol_tcp_sockopt_congestion() checks the name in optval and rejects
> "cdg". do_tcp_setsockopt() then copies the name from optval for lookup.
> If optval points into a shared BPF map, an update between the check and
> the copy can select CDG even though the check passed.
>
> Copy the name into a bounded local buffer and use that copy for both
> the CDG check and the TCP_CONGESTION request. Keep the check before the
> recursion guard so a request for CDG still returns -ENOTSUPP.
>
> Fixes: eb18b49ea758 ("bpf: tcp: Allow bpf-tcp-cc to call bpf_(get|set)sockopt")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Moses <p@1g4.org>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

