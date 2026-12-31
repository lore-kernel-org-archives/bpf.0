Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727594;
	b=WpL55aRLvXhD35HThdpAsyxBYPI/xXYhEhnoDIkgBhgFl05QcGT+3fmzm7AdAaUE/36Z
	 Sm05BpEfBjGpDNjseeYquqH81PEXn6WmAwVs8QjV1oNA3MU9L0VIHOpEk5/NB5i6iBFpy
	 c81NK/m0IEBrdqMn/b9GsQNhOFZkv6biADc/PnfGe1lVo7ji3xBW8ZSEpMQeSY63nKNaL
	 1JNXhE+p23BbVrRoFSyolBLAkW+Srr69CT5QKIMEqAMtuM39AAJUNUeCj4gCms6nFU7Z7
	 I3CXrwbZk5L4m32PX1FhNdylTs8XZb+He8w8qqMYfKRClEENrf7h/uJzrPJ5pRHtDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3x3Kr+r51+yOh9/aVCAyDAx43Qwwi1qp7WU7KOxLDFQ=;
	b=HJvNU/GF615hfE4Rv5DSSr686qoow+4MZKnf6nguXkGog4UtC9PINdhCgFyaM4uBOUvc
	 5RuGJ4YdyCYbqrFKxs6+I4shVvhVyHV0AuUHOsYT/KyQRfs0D1jxkhO9kOGVa5Vuy4ZMs
	 L3xQM1F3nu6cjWFoijwh/PGwcBWzoLOFJXXKPK3FImEQ1sHnJsFKFMsFoIiAyhbgz/wGt
	 Bc/UuOMmaUxkGXInLGv9/uOfNoDVLI73pTJa1JUwsjCBJpc7ve1hGkcidNuqrN3aQ1uGm
	 eUh5dsAyfAe5Ik5+/ISKfR5FruqDSVLsaH7ASdTg241LF9Jd601iuKjbTqCDH9+BfQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOZWMC5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E27606A31F;
	Thu, 31 Dec 2026 14:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOZWMC5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1DD1F000DB;
	Thu, 31 Dec 2026 14:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727594;
	bh=3x3Kr+r51+yOh9/aVCAyDAx43Qwwi1qp7WU7KOxLDFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fOZWMC5ZLuGsaOWwzchchuUhvXbCvoW/nOZ/wzh/BesEdQjSLt+SNd03Rwcz1VGLQ
	 XxP4xICBkgQHdojOTCG7TgcagMnry2isaTukg90QnM81ymsCpuZArzAtoICTwuPzql
	 0I46m1ZOnN2zZbUyCw1nymjIV+mhkqTszJYd1vnARcNTxhXjTyI8mNfH9NTlynERa5
	 0id9cRkU6ieAlBpthONokqfguPjStSVCytD0SOaaRSC+jjcWrjOjYVYptDIuffz64a
	 t6+98ijr+FDgsM4X16/EVdkyyuHE3QS+7tiinuqGAHkbvYXe04Z+29AARBS1f069YE
	 kZOfdxhvB9L1A==
From: Sasha Levin <sashal@kernel.org>
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kbuild@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: Regenerate module BTF when the link command changes
Date: Thu, 31 Dec 2026 09:33:11 -0500
Message-ID: <20261231143312.1746621-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <0eaf9ad0-4add-4bd5-a652-acc454029f6a@suse.com>
References: <20261227010906.3143020-1-sashal@kernel.org> <0eaf9ad0-4add-4bd5-a652-acc454029f6a@suse.com>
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

On Tue, Dec 29, 2026 at 04:47:01PM +0100, Petr Pavlu wrote:
>Two other issues are that the BTF step isn't rerun when btf_ko changes
>and that %.ko is missing a dependency on scripts/gen-btf.sh.

Right. In a full build the modules get the script through vmlinux, which
depends on it, so the second one only shows with external modules and
single module targets. I'll add a patch for it in v2.

>A better approach might be to introduce scripts/link-mod.sh to link
>modules, mirroring scripts/link-vmlinux.sh.

I like that, and the lineinfo step could then drop its own version of
cmd_ld_ko_o. I'd still keep this patch as the small fix that can go to
stable, and do link-mod.sh on top of it. I can work on that if Nathan and
Nicolas agree with the direction.

-- 
Thanks,
Sasha
