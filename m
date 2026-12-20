Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781630;
	b=4Gy9O7zFN2LnHCwQ29rZr1KcJ8zwATbdqFN0c3gK4D8ARnx8Z5qMyTfGbsh4/UTjhzEz
	 OspEycEAtzEz4RxVujNlAQTuXeh01UdXT0qdWbEGb2GBy2sF664BN2DEmiABR9kxXLj2+
	 bl6hjzBJAg+6VFApbhT9JeWFEDZ7qI4zUznnIHwCoRnK5YHk2HyYdQQtcD/CDlXAM08uf
	 IxkiE51Y40zOuAqXQAAJXGFx3rDSV2sKXAz5a+ToAfK2+pQjWcmBHcm5FwSjMGKnwBTmx
	 e4pi47yTeG5yoB2RK15fRbE4AMgm8uRZCvVk3oL2+ZQE9bE3MpqTsTyOLV/GBvXnaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781630;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=czYYMg6CMP5Z25Ybe4WQo73J2fwIJVYGsm8OAf3Mq4g=;
	b=tVk3NUgTDAaXovgE8B1zIbK4ukj/oyG8sXu+1KTTY4KPRWwQaLK+9+ephR3QmEeh+Rj8
	 sF8J2IkHm21eC1kr8w964gZvJFPQGFaVCB3P76/twri6bzogB7NuBskOFH0omXHn+fCJQ
	 h2GC0dnvooRz6opM9RlbOzJiNvAaE3A3IrPctcciNL0vAKXlLLyioxRSSB7pDFCy1bfen
	 AWDV4uQ0I7tNN1T+RWdhGLsJ53ZbaMDVcP6BC84a5SvGXDK3s99D+XNYiqJOouoTJ3ZF+
	 IqMz2fXGiU7A1+9leEQ36k8+zq02R6RcZHiuQ+tC+2Fouc0sCkZZve4QksfseUwKc0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmHfvJAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC4F606A31A;
	Sun, 20 Dec 2026 15:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmHfvJAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012861F000D9;
	Sun, 20 Dec 2026 15:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781629;
	bh=czYYMg6CMP5Z25Ybe4WQo73J2fwIJVYGsm8OAf3Mq4g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KmHfvJAvXd/pg+B5JybSM1VQWAILvRrjAJTtSQg8s3i6D+Q5NSi/C96mILWdKugDt
	 bPV3p3OqUOzUUvrGr2EQM5RlWcBVtzEcBwAdzyEsbBU/lU9JOCdDnlLUGLg1LHzxQS
	 1G6OHNvvMVCQQCO3PXRulNp5G0cPaSpLh4w6GO+zpXemhBk+2ntSqTloRr9tpJNlZ4
	 3DVO8c1sSaVYyHUaFS5kizSSV/cRtkGDWeMYul/bfYGrDHtmgosCSC3vYznfdMznQk
	 vmL39DYZq0VYgTn+aTe8QrXZvhJE3L29OmgW/QHL+Rjp6xZ7lFuvVv23Q6mYH9bhBj
	 +visES1hErqlg==
Date: Sun, 20 Dec 2026 07:47:08 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Shuah
 Khan <shuah@kernel.org>, Dragos Tatulea <dtatulea@nvidia.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, Simon Horman
 <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] xsk: Give zero-copy multi-buffer pools the
 whole chunk
Message-ID: <20261220074708.3b786284@kernel.org>
In-Reply-To: <20261218081905.831289-1-bjorn@kernel.org>
References: <20261218081905.831289-1-bjorn@kernel.org>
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
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 09:19:01 +0100 Bj=C3=B6rn T=C3=B6pel wrote:
> Commit 4c75f44bd87d ("xsk: Keep the shared info of zero-copy buffers
> in kernel memory") in net moved the shared info of zero-copy buffers
> into the buffer pool [1]. It left the tailroom that multi-buffer pools
> reserve for it to net-next, as handing that to the device changes
> buffer sizes.

Tempting to apply but people likely didn't have enough time to ack.
So let's revisit after the merge window pls
--=20
pw-bot: defer
