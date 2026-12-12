Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105738;
	b=j1OoslRjVqI9ER7RsXN5eDDwH2jWHuG0daS2KCTa9pUVyOHdap1xHZzcZpV7R0WOdjSu
	 cwAQ6rCitqqS48SSRDlGC07KLxiVmW7bG/zt9xaSQvlkmP5NLrBh3UU4REsVXOhTHuaZ+
	 VW3I0KcrIJlqTgH6uw4bJKtEai6E57M0ygekz8sy+E5hIz0qs0L+90ZfyYb3hN9DH0oMv
	 rbaxVfZIpJboOCGoUb0qCYzM0eKyYzYMzXF+ZKLBRsAj675G98VLcbzL+t6MrLj0swFrN
	 2uLa+OVA0cj0GyVAtnh3vItZKU9Dw9ztLTAvxrV6VLVXAUfKP3HFBWyYCzQ1xE7D4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vBPyM3MYF7sToYUHg6sdtvnNyhnkMyXd4Al0b4iSeMs=;
	b=eW9UfI+FSx867m+X3FwSAb8fUMPJLq4iLRWfiRJAOX0uLPjCNBxWRJXwK87QgozeNSBv
	 PDxzYAT9E9jhr7dHWW1AxY6+RMru16q9amTlVcXL/tUIPGPhzf+N1MVjXjirUxoZTg9Gb
	 jULPWmJQgcW9XtBnhKGjlV/umwcHxMaQsnAImp0wJOLb0/uKf0Z7oBcHo1KSjfy1odhfW
	 I9LbvpXU7tQ68gfUhHsYjUXV+UfW7HHXqa2WWH5c7Gq000EVPymwLr4MtpaVrSHlKAIMb
	 VUsa7pSozbfsvyjYBvee8WJ8ABP7QGwXqW3jYrbfK8kIAY7NQrIKeir4LhAx+HPjD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFNpaymh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772E2606A338;
	Sat, 12 Dec 2026 20:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFNpaymh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 325571F00936;
	Sat, 12 Dec 2026 20:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105738;
	bh=vBPyM3MYF7sToYUHg6sdtvnNyhnkMyXd4Al0b4iSeMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CFNpaymhXQ+1r2ZhFGCfzp1xuyuZ8GuttpAvTyp418uLg7PnMy8FCAuXKKovoDLFp
	 bWreVoC94NZm/pL2f9zrOFqXN9BFMvtauJdhJXE5cSvf1I4FjdBRvVFhMZtf2orsGC
	 ZOctQ1Lr80DnVSA0EpIsSI06mRTbgNYy7lFevZlm1aB5wWZY3hOExenV1o8NnnLiG4
	 0f9mXLzWd0zjOJpMwrEZgFfLqJLGbsg4aa8IHNkh/OtpNxXykWi1WAeEiaxCLwCun5
	 FXWr7tkxpOpyC2DYHCeZLGyRfy8Fym82iFAKkgge9vmeXF71UGHluMU+b2BysEgq0j
	 Wi32/0QMHiTVg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y 0/2] Two BPF fixes for 6.18.y
Date: Sat, 12 Dec 2026 15:01:51 -0500
Message-ID: <2026-12-12-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-bpfjit-618-v1-0-7e65b6197763@certik.com>
References: <20261212-bpfjit-618-v1-0-7e65b6197763@certik.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> These fix CVE-2026-98816 and CVE-2026-98813. The first rejects a blinded
> jump whose offset no longer fits in s16 instead of truncating it. The
> second takes a reference on the map BTF for the hash map's allocator
> destructor context, since that context can outlive the map.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
