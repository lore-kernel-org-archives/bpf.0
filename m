Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524206;
	b=h6FOYv3gl1WCYyMae+xA8MLPMcHECmwcVmDuSv4D6bAX/TDQCH8jkkP79/DKhBIFWcKQ
	 s335MXES+menKn7ZiK7SMvE1I2xH+LMN11llZKMKLm4BOEQkk78nYlmqi4qQ2AFV48OzS
	 h41oK3Go62fjkqdh8EkBhtVjAXLdkEna1GVNyqzGOtxRVGQaAa7vsBQR6p4iLMLsJMjcE
	 Fnl5aXGRtQhHNGM9nTEmCi6qIPCkuFTlsT+JTqgJWrGw7V+79jCc+3+X4F1rpbcBe9CQu
	 ceseR4yrYU9c0SIXhrLpF438rnxfwR7bul4IaCgsnS3/LW0VwzqON5ukC7sv1EBHgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524206;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GYKxWLgnIT5qriFWNfChz/EtT7dyQk3dBldvo9ZLQeE=;
	b=VHgfwZ1EOKDvVK64JkEAAIp+dZpARxqNaWnR+mdOW0yAieCz8vasIioN8Fqjo1KQLoYn
	 Z5fCC2ooXzzUp20HBrDtDi0suvd2pRhf7QxDS24Ni4MkU5FLgF/7ZT8XxHOH42pw4/wCf
	 C2HtYHTl/pIzjGQLPd3KGVqXdOlg53WRbauJ79Ii+xAys5itFDikBwCOghX15x2B2XKFE
	 UuD8m7MEZVCwBgr0AnG53TKkRqYYyQNyEmizJhQsMlR40QRBeyVB//lqgB1tdJvPPAtJM
	 qYi7RR5+YADtyxl0VZjOvgCuaxKc9GZzGJUYScJraovKUihfOHetBZ71mf+OJg4fV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtnrpAXH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E502606A32E;
	Thu, 17 Dec 2026 16:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtnrpAXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AEB1F000E4;
	Thu, 17 Dec 2026 16:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524205;
	bh=GYKxWLgnIT5qriFWNfChz/EtT7dyQk3dBldvo9ZLQeE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CtnrpAXHc8uEH7W90wW6lobWTvcMwYqKPBPmZihUWnaz6PyrpXMu/D4+AwlOTCeoy
	 lyraX6ikVPG3eMGPVWCdwqMBQrKOsu9LEn9dXwN2o25LmFiomuyap40b8KFpNXD8Ha
	 884jGZ10Bktp+kxYdL2XrQHTk3CugH3i29abV4ksoXoGQuDT8fPlB2mxCaYfp1MO6w
	 88S1ubVKpH1t8dc3k+afZfDBwOW1hWZFz+6QdsyKyaI9ZpO0O7usjEIpYv/v65ZR9Y
	 HG9lwCfAyTP+ipUbuaxUJZvMDNue5MM6l/8gWmqvX/nF7K/lifECyLKBxXaYULlidM
	 WCEdv1etQ1Png==
Date: Thu, 17 Dec 2026 16:16:37 +0000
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
Subject: Re: [PATCH 4/4] mm/vma: add struct vma_read_ctx for VMA lock or
 mmap_lock readers
Message-ID: <ayQK2UNk6GkEtYC0@gremlin>
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-5-surenb@google.com>
 <ax_nj1cPvx4MHd2E@gremlin>
 <CAJuCfpHqPZ=_XkEo0aovvNPHJ+MKnTL7R-rTiUze-UjrSBov3A@mail.gmail.com>
 <ayAkJw0BH3Z2ryUJ@gremlin>
 <CAJuCfpFHeGPUDwihZN5_tSDdhWogoT1arZ-AdQJK=Wh-rEkmZA@mail.gmail.com>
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
In-Reply-To: <CAJuCfpFHeGPUDwihZN5_tSDdhWogoT1arZ-AdQJK=Wh-rEkmZA@mail.gmail.com>

On Thu, Dec 17, 2026 at 08:02:04AM -0800, Suren Baghdasaryan wrote:
> Hi Lorenzo,
> I looked into it and could not find a good way of reusing the APIs in
> this patchset to simplify uffd locking. They are different enought
> that it's not a drop-in replacement. I plan on deeper refactoring of
> that code but it will be a separate patchset. In the meantime I posted
> v2 of this patchset here:
> https://lore.kernel.org/all/20261217155756.3506853-1-surenb@google.com/
> Thanks,
> Suren,
>

Ack, fair enough!

--
Cheers, Lorenzo
