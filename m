Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832058;
	b=jONYelTOg375QnC+f5WZGifJXn3Ivstlj4CjCNvpNgTaA/XEOX/bmETVjZZ4YBTEtFq5
	 7NuSC/xVQhmHnL7UZ2K02z2LcJBvwhN3wANO+22KrcDvCZQLjbVT9lta77MKaOAo6IBxr
	 iFiH7qfk0LDfayIKhQr0cAYBv9NXt6zEvo174l9fF3I4bR2wECy/Bq6OimBE8gkFkP7Wm
	 QQu4hwVhx0OMsl9MopNiZR6mX2kxyt1OWekjQaNxOMZcyac2nt84jQ2cj9pO+GfAcRs3M
	 FaCIuxMdtfPWD5HCbdVoz7pT3oaRSpWicJku/KPZT2vu5Nt8yVwvoFF/eeAkZNizEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832058;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=V/x4bAi5G73POVe0h2+QFEZXLkcmXQ/nT1EEl/dz8io=;
	b=FP4eCfbPZZaeanOqzciEuGe3F/wI3i82x9LBeHiaAj83UT+vbPCr+2DTd97iQbRZy4CL
	 VxnKnPJCjnKPtO552Q/64I+vqOFdUTlSM4eXIH9BRUzUsyKqKq/L4uHsUcM1HbM3Iqg9P
	 MM1soWit1D2yearwJa3I4PFxCMbs1iBU91mhBeokpHSmZrghtFagFBsWTS5pkg11DZ0ge
	 vXik/4MFBGXyTaT93Gc8uhGUqE0vqVQdw8M7aaterdhV8EiJcgj+mKr5QDb0ATfFXqauV
	 XCKOD/H7ZvYXyCW2LJpUhREa6elqUNabH4gvywBYoBgwY6+PpmtP+7tUAHk36WL4AOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="h0/my9Vs";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3639D606A31A;
	Mon, 21 Dec 2026 05:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3639D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h0/my9Vs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=V/x4bAi5G73POVe0h2+QFEZXLkcmXQ/nT1EEl/dz8io=; b=h0/my9Vso7fmwQ9mhw5vevXQ8U
	gpYp8zxW5zY3gxBhE+ckSQIuPApz9J4xQnmUjAUvAa0ntJ0dLXz+R5BnHjC/c/GYGv39yDK6zPFQD
	bPV7KC5SAPDBH0XIE+8e/laJdPsvNmej35MuktD3mkLBEMFBzN4JNuU4JKehFWZ5zyevUWCrJqcbo
	6kXbTAm93xqb+fXLTh3RxFDMpyH/jBFEM9x64kRmQ6nfncx6HsC1O2juUe6uEmAJBCnZZbIBuqDt1
	0edJMkpteTs/UhAHVmX9FtMblIpVzdcyq77i8vnkyEmg3zjO0v+Cnv3jUznOW4zpi2OUJ5sm+mZ1W
	ANltOQ/g==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWFC-00000007Dxt-2hxQ;
	Mon, 21 Dec 2026 05:47:34 +0000
Date: Sun, 20 Dec 2026 21:47:34 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Josef Bacik <josef@bacik.io>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Christoph Hellwig <hch@infradead.org>,
	Matthew Wilcox <willy@infradead.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Shuah Khan <shuah@kernel.org>, bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 1/2] bpf: add bpf_file_readahead()
Message-ID: <ayi9dgCXXXPAbE9j@infradead.org>
References: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io>
 <20261211-b4-bpf-file-readahead-v2-1-4a0e6325a0fb@bacik.io>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-b4-bpf-file-readahead-v2-1-4a0e6325a0fb@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 14, 2026 at 10:09:28AM -0500, Josef Bacik wrote:
> If a sleepable program reads a file with bpf_dynptr_from_file(), it waits
> for the file system under rcu_read_lock_trace().  Until the read is done,
> no sleepable program gets freed and nobody can detach a kprobe.  That's
> forever if the file is on FUSE and the server doesn't answer.

Sounds like that needs fixing somehow, as even if you do a readahead
pass there is no guarantee that the data actually will be read into
the page cache and not be evicted until the data is accessed.  And that
doesn't even account for file systems not using the page cache.

Between this, and the previously discussed and still not fixed mess of
freader_get_folio bypassing the pagecache abstractions I fear like
this code might need some deeper attention to fix the underlying issues.

