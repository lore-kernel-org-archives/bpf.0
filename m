Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615383;
	b=xNTWLqFPkA/NJoYyLxMJsLJCgB/pbwW7uuNhYFnbIdijje/eZdNMOnJadw69saywpjER
	 ze+QI/TWBy4mEdhbjgtXi2qnMyyS0eodTAruyl0AK5HqnR5NnGCdnDpbBxKe2Uic1zyN6
	 2SIV7lsrmhMuphy/E3qhIpLHhMNPps9TV1XeiLTu1Du8WkN5jo/t4bJpOi42cWMw7ULnh
	 7/mvcfscH+i+R1iOTUDMKpkHVAyHaiXvSDZ+K854zimQ9+/z2NlqZ6UAh75wXMHfjLFIY
	 5UyaIgXYt3n9PHI8mian95CC7YLPAq3noG3zdixDxm504Yn/F1MHYbEo8enFUiKgJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615383;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IB7gV1gG5YfkXgwMSgT9tvz6uVjZDaZNCw29XiwvIgY=;
	b=FhIAOmx8U5hYCCgD+k8hVhv1rBCTWSfHAAZnoAO24HO0+IgF21fnKVXt/7edb6nloomP
	 iEejXPQl/kFSojKen1ViSOC4cqz38U18PtDj2jiidstJhb4t8FelHEURc0+EXyvdNNEdz
	 62qL0A/3+B9UMeCIciLhsQsRRJhBNt+LdhzXcbNvmiehvdRgCPXqFVX+HEFAIj46OcgE2
	 lPYFrGqcxWM58hKDKfbM/Ua29trd3KJbZk4HtUP/twTgwpgxQDZK+gmnf63NzM5ZulZPC
	 vSg927vfPFDKSXknw9JB2OQlbI2TR5TIBSXE735TjiXRob9fCnArM5xCzgMVXzClz6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgC4YbXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E931D606A32D;
	Fri, 18 Dec 2026 17:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgC4YbXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57721F000DA;
	Fri, 18 Dec 2026 17:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615382;
	bh=IB7gV1gG5YfkXgwMSgT9tvz6uVjZDaZNCw29XiwvIgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YgC4YbXtUKmfmORiD9X8LMiwQ20nQZ3RvoxVicOsevOiqJYxZwXQ3SflePzhBvKL9
	 b8bJ53PNnAkhrgVM6OyuLefDVJy+27ifLzNsfojq5cmBjsdr7gYLP46G5H4T5WerxB
	 Cu9v5ebZ8vvpU1RJSG1HjoK+Lgj5natwBwPGPE8ZMiNFpcBZjyB4X0l07lVnI193BD
	 bJPGV/kRmNiz/Q+rGfVTOnhiNN6//nd8vI5u41KhP+1+gaUd1q74Gl3rMJy6C5X63a
	 BpdbL/56UKERQpPwWJM0wCDei+e9T37124tdO9X8YegZdWmxT+JpomCDlrwQ3Ioz2y
	 +QaaePEPW9Zww==
Date: Fri, 18 Dec 2026 17:36:09 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev, 
	emil@etsalapatis.com, brauner@kernel.org, jack@suse.cz, adobriyan@gmail.com, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
Message-ID: <ayVu9RAJBr1pJBN5@gremlin>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-4-surenb@google.com>
 <ayVHNPdWoUnB2ebI@gremlin>
 <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>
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
In-Reply-To: <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>

On Fri, Dec 18, 2026 at 08:34:13AM -0800, Suren Baghdasaryan wrote:
> If what you mean is eliminatig ERR_PTR return then it's done later in
> the series for this function.

Yeah, that's what I meant, and I saw that obviously only after having said
this :P Thanks!

--
Cheers, Lorenzo
