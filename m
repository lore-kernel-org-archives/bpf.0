Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122651;
	b=olov4UdJZ9MqoUWON74rO+57C9yt/jvMMX3F632RPL0kCPPD7bbcItWh3t1z65h4egZM
	 etPHDm9Q3uIZaLDbgYfhsP8i7GoBVitWukPuNcPwsPLDTwOO1ImxxuRuynD1o3XPoc6IB
	 tp0SNe38Mvr31XO7yN/987p4aLjuoHXQiU2iZk4jpgsYbcYT4DhpCeb56QFdz95LwdRLl
	 6ERcW5B6kcypVp3asRsTv9L/JQkPCydbvsfCFItDoCHWLq6zo2dMzFEx/Sw30TM/xAGfI
	 vE0CS7ODNVxlsHWpDPCDYYIgt5JMPc9cEHUyOqUxn22mxj7CfaVATWtu+t95aEdS3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5Avv/oh1IURpEXF9VxrCrv1t1WcVOt7tLGWfpGa5VrY=;
	b=DgcV4Cj/dGOV4uJRtEl0JPwlnoV5OeaiVoSni+ltXO9t34mbOgDJ6W00aLLyL2V6IY5j
	 L1VDYHRgi9O2tzEOJXWyN3c/Ity7pp7KMpfYKs2Ri4Q/CpnZh7ecgNoaVSTx2yxTLQkWD
	 z513UShCBBA57T9XicPtnxNBIxRzChk88xAWtp5bWSFEOj+yjoHniIhW9KGlElD96oHYn
	 YkI5xQNiMeJZVXYHyllLr9o0CWDv/fNwaeZh7uQRUX4ASVXEBJ7l0zckfEbNECG5awiU0
	 61s7Ri9jieYmMtXuE9pcdb/OqOerVuFbZtykoQ18sDvPPcJeqQHLyAjkM/0GOZ6E9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq95jnRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAD9606A33A;
	Tue,  1 Dec 2026 10:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq95jnRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953DF1F00898;
	Tue,  1 Dec 2026 10:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122650;
	bh=5Avv/oh1IURpEXF9VxrCrv1t1WcVOt7tLGWfpGa5VrY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Eq95jnRpAAjmPDdDNC5R1idKl/afmzxD0qwWIgvyLAR6phJKe//x3ApS+RTnX1+Kw
	 QAyFpiBmZi9Mz25N8jbLMMBSPgF4hfDyTCS4e2oxxnOfVwQPJK9gqKmy9GC9cMu4UA
	 KT2ZsSsv7bZ88HQ7zrHbPu/7pe01+H+QB309+Q63BACw9hRzIc8gxxPqF88gOQf3fj
	 Ac75wylRM1HLxl8Pgi08W5qxfQV5N6xMojsST+gR2fMln3W3ww4RzrMe4hKt3vkUeO
	 EphPHLj7NK1834VhY31oIyRPWT52XB7f67XAgEZI+R5a0P794u012mFZN718VQTHbf
	 3Zmo1ep+YH36w==
Date: Tue, 1 Dec 2026 11:57:26 +0100
From: Christian Brauner <brauner@kernel.org>
To: Abhishek Khade <abhishekkhade69@gmail.com>, bpf@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	viro@zeniv.linux.org.uk, jack@suse.cz, linux-kernel@vger.kernel.org
Subject: Re: [RFC] bpf: Is an open-coded bpf_iter_mount kfunc wanted?
Message-ID: <20261201-datteln-umbesetzen-rundlich-4291926d5a8f@brauner>
References: <CANspbQrVUG8h5ZWBW6croG=+VnDoseeJvPwid=gYazA4aKRjOQ@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CANspbQrVUG8h5ZWBW6croG=+VnDoseeJvPwid=gYazA4aKRjOQ@mail.gmail.com>

On Fri, Nov 27, 2026 at 03:43:32PM +0530, Abhishek Khade wrote:
> If an open-coded sleepable iterator (taking namespace_sem during step
> lookup and returning a trusted struct vfsmount * or struct path) would
> be useful for BPF LSM / tracing use cases, I would be happy to work on
> an RFC patch and selftests. If bpf_probe_read_kernel() or userspace
> listmount() is preferred instead, please let me know.

It's not something I'm willing to entertain just yet. Either the
iterator holds namespace_sem across steps and a BPF program gets to sit
on a global mount lock for as long as it likes, or it drops the lock
between steps and then there's no stable position in the tree and the
mounts you hand out can go away under you.

Walking the mounts of a mount namespace is what listmount() and
statmount() are for. They give stable mount ids and it's possible to
resume from any of them.
