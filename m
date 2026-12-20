Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773513;
	b=W71x1sJAcjshgghdvtryiGFJ2+aIeL5dan+QVK/IC+TcIg7zzyRYru3lBP3ehgVvUPaG
	 ERAGCNGxj99AWTUSJsU7Sml4yexhKTK2YB17N1Gi++MA/eWshTRFo8SqLBvK7CmIU/DAn
	 y6K3pldYFKlbqA9BTIBPW0FTEb19wHOvf2PGHd9ZtegrmalStS+GHWtdxmfWxtAh3XW05
	 CWqMOS6IldG0DmtNUF/gl+CKhQfs05cfnMiSYiRKqGBjhN1YlA3RZSGO4ICDmwCGdZWb7
	 AZpk7GAa+b04vvaaK7U19op3dpYeAk/ngR75u0WeCDKiCQRE27EvxqBmbZzz9WvpZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ugygqCd51PS8grZAnf/C0HXIYZZd7wGyrJKl79wdQdI=;
	b=DEAefaDcA40yYJhuBed8DdORC0VYtdhzPjmdgqKg4JVD+ZUd9hibOFnLjnuE3g8sZsvs
	 Rd99SQEkATCdE2So0aL3i2Lz2tP12kd1xrDrNZNL38m8m4+NPk/SUuGn705LiPHowC5Qm
	 338ztOFpAj/PMIpeM3wXKlK6OjD20nm28uUow5Sm23O8cAyi/zmiIVp1vtW4d6K2RScM3
	 mgPWQ+DaecrWDg4E7AwD1vq3nHhJ0FWtUDg/RRKYfYVCFiBoL/n/67dBoRV5vRU94NgbU
	 E0eR8VFfeJe8J7CUJxKqu1QGOpSnyeF8K/+iknLCEYXzP74v8gtU/F9vFfK4to6I53A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXDCeNpG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDB4606A31A;
	Sun, 20 Dec 2026 13:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXDCeNpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA50B1F000D9;
	Sun, 20 Dec 2026 13:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773513;
	bh=ugygqCd51PS8grZAnf/C0HXIYZZd7wGyrJKl79wdQdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XXDCeNpGCSsgCosEVn1Y6BbwjiBzD5FLYNGoQv0Y4lM8VMW1M2IpekfkA01p1sNR1
	 P41chL2ENs0d0vKOAZ5EXJxczvDhoxFdr2ghRvo/HAtc0CP3Cewrb8cCTbRKB7Hc3K
	 rF455KFRvC7ymF8TuJv5lSfpYbmrPn6jLlBNmETsLPt/nIKWv8zJzx54A/5DrZm7UP
	 kmxQuivGaCw3FWm6LYbsrq7I4MUkIxUp5teZ8qPO+w2ICu9t1ey1mff7pi6h7PM6r1
	 MbJgP2AhJwYWZh2ZDX21Fo7JhHXe4Wq+8Ql1/frvXK/zBQ5rWzgxpQ7qke3j/ubNLM
	 85xL6JEQa1N4Q==
Date: Sun, 20 Dec 2026 14:31:42 +0100
From: Christian Brauner <brauner@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Samuel Wu <wusamuel@google.com>, 
	kernel-team@android.com, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
Message-ID: <20261220-ertrugen-insgeheim-kopfsache-57a7f10df47a@brauner>
References: <20261211013215.2443888-10-wusamuel@google.com>
 <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
 <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>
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
In-Reply-To: <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>

On Fri, Dec 18, 2026 at 08:23:47AM -0800, Alexei Starovoitov wrote:
> On Fri, Dec 18, 2026 at 11:14 AM Christian Brauner <brauner@kernel.org> wrote:
> > [3/8] bpf: Add bpf_kallsyms_query_name()
> >       https://git.kernel.org/vfs/vfs/c/be3b1d4466a6
> 
> FYI there is a conflict with Emil's
> commit eb7f20bd44b7 ("bpf: Speed up kallsyms dumps") in bpf-next.
> It's one trivial hunk in include/linux/filter.h.

Thanks!
