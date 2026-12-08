Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761814;
	b=W7OLVOcjnqBxw1KJBAIinKGlCI25NEMY4Y7ltZYQYT7gcsXvI2iXNDsCYEvpvqPfzmvS
	 kBBGbKCFqhi7/dIcGVLwF7E2QVC8iajfDO1aIQz6G5aT2r6Bu/G5fGUMiItFOlVADV60L
	 bXbFh7c4J3Zp9sQL+nNJsIuZQzS3zHutLtl2P/X/azpqQfSS9BS+fdvpp7xqz0Zxxtrcq
	 e9dzRs/ZRtv/eG0DsrL5H+bJ/ngaSORuIbXxZ62B8rlRbYEbsez3k8Az/3UEbyETAFIHl
	 Ul+AbfTSldFhsAwg2fTAKgK2Q0v+/zTDpf+NUOMr9ChqGtf9C1O8sqHlp4USul8Ym1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761814;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q0xqjcQIBUYe8UmcDpYt9Ex087mqPov7vRC+vmXqJpo=;
	b=ICtKCWiwD25PMoBw0ZmL3sVnggfbTx6iyLJtn1fmO+vqdYnLEMQphlKJZBkc9RvcHdRi
	 tz6Ct0oh4ow630FPFchZWZf3lUTxsBkcf+seVuImszHzU0lJxjKt+ERzImt6OCYWxSkzo
	 QMTMuZu40A5LLLNRMZO6Qbru5WpeHT25OuuLbi1iZ4AiYgwHv13HsGIEPbC/3UTMOyhkj
	 HJkgZ6arRz5FzYOSVitaBBCdiDKTYVhUjd6r+eWLxEC1L2W9tGhgt1iqjB81UWMC0WVef
	 7W/Tw8o21pFN4EfYvPKl1SUiMmyPQM848X543aJy395YPPvsyBjBSJEaxGZphmRIaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqnoQm0j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5690B606A32F;
	Tue,  8 Dec 2026 20:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqnoQm0j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE73F1F0092B;
	Tue,  8 Dec 2026 20:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761814;
	bh=Q0xqjcQIBUYe8UmcDpYt9Ex087mqPov7vRC+vmXqJpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HqnoQm0jfRH4GhMvjVChxowEyY0Pw8K6TB2orMdqKTCxuKswH9XhEY5Mk1XGK2CiJ
	 Nat9huC/36FiThLpUMCsicR0X2Xpxj4qMiKYNUAMPwYUmh2MbNVerrmJdMeRGNCevT
	 K23BjO8q2nlncPJKFSclzEO+RGYN389gQXM3znNYaXtrEswucO6elmORQJ7Tomb3x0
	 W8kJKxBL23UydMN6ZfGS2eaJBjefG1JcnV8pNtR3aw2Yd8vmdI+ZhewDfQAgiR7r4t
	 i6Gtowog7vrjjQDAat5rwK+oetQCzZI428OOsgCbfiukgiCOvfQabbtZCYp/cKUAf5
	 m98HvVfenBHLQ==
Date: Tue, 8 Dec 2026 13:30:07 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Vineet Gupta <vineet.gupta@linux.dev>, ast@kernel.org,
	andrii@kernel.org, daniel@iogearbox.net, bpf@vger.kernel.org,
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, linux-mm@kvack.org,
	akpm@linux-foundation.org, chris@chrisdown.name, acme@kernel.org,
	yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
	nsc@kernel.org, linux-kbuild@vger.kernel.org,
	ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
Message-ID: <20261208203007.GA3637786@ax162>
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
 <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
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
In-Reply-To: <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>

On Tue, Dec 08, 2026 at 04:25:56AM +0000, Alexei Starovoitov wrote:
> On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
> >
> >  include/linux/compiler_types.h | 8 ++++++++
> >  include/linux/percpu-defs.h    | 2 +-
> >  2 files changed, 9 insertions(+), 1 deletion(-)
> 
> Nathan,
> 
> this is a prep for GCC build, so kinda in your domain.
> pls ack so we can take it via bpf-next.

Sure, this seems reasonable.

Acked-by: Nathan Chancellor <nathan@kernel.org>

-- 
Cheers,
Nathan
