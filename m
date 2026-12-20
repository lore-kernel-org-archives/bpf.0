Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777762;
	b=4vgXK1LgjjF6KeMw2NMm5hDd3H6vG3TON0kNxSgBttNl9iozv5wZ834l3936YNJQYn09
	 PEXktp0nt+DPHgRCgVx7dZUO7buuBADwkA+Xmlh2BP6FnXRdQBPSuWJoAkH0F5kKYqToO
	 ugWrM2tGklPcqxquJ9xrWOzl74OpEXJVLWzcyFCXTA7DXx/8d+dy2EjGoc2PJprKyzIh8
	 g/nqZPeg7supg20xOUzYj5GBb1K2MZKCKrvua7J0KQynixsbHxhMWDo9V4OYO7Z6shHdX
	 n0foXxDJLiLxNDVEFQjfnnBRtTDBjkmFjwLB1Judco3W05aqQn+COzhDVxGh03SL/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pQERfh7TMgPWHkkWva6mxaN9NH4WatnGcSXgUQww7Bs=;
	b=MXAlycWrFeHdDXorbhOFCRLg7AKE8YFnc8sCrxBn6rO3ksc7oKn4r6yTHce2ebLQwPDO
	 A4YKiOYIHVl7VrkF94C4rljVVlDtmzY403RzejL4nNcBMREk2PooAQXxv8RTSmLJzcDtn
	 wfO97ma5u1BzhvaqPzWdCMPspf7XqUApWdLzmRD0vjUwDVlQJAgxq3c8KH5rFntfMyvnB
	 ZQ+yG4zPhOnCL/Wwzspxyzj5bLX1iR0qV4xyQ3mtjigkzoZl/kIkB+iCVvII2eehNye61
	 vggLdW1AHnQ9JGmiZK1G47vGXyMTWoEE0NtW/D9xPX8RQSFRV2BlVOfwSFMw/N6P56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omf2PIed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1E3606A31A;
	Sun, 20 Dec 2026 14:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omf2PIed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5575C1F000D9;
	Sun, 20 Dec 2026 14:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777762;
	bh=pQERfh7TMgPWHkkWva6mxaN9NH4WatnGcSXgUQww7Bs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=omf2PIedhGjVn/I+wr+nMz4zIwkx8/GEbjFsdAid2pDNZYhUsmf0wesUhwZZ91I7J
	 fy6rk9QZT1DSwhahXmW4dyRvii7p9kmjElKyLPnz/m4AlzZzpnnxFyWufUcKQ7QV4B
	 FkrQ8TVkOKEuwzaMOknV6KAAy+W1MVljf5aQp9yqkpuejvV+yBwRTIet2LfsSOm+q6
	 0qPdiLgRdzJR7cNxfjgKBednaOfw3h5H7QUIlb+fJLqawD0KCTkg3libLo8V0X1SXq
	 8WmnYN3PGcG/c+pu4LNt5xu2vBKT8FONTmqcG0A4Peb2QYso/l7kZdWFhuN/wJqXL/
	 g+k/BcV4UwlLw==
Date: Sun, 20 Dec 2026 06:42:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org, Chris Arges
 <carges@cloudflare.com>, Mike Freemon <mfreemon@cloudflare.com>, Toke
 =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>, Breno Leitao
 <leitao@debian.org>, kernel-team@cloudflare.com
Subject: Re: [PATCH net-next v10 0/4] veth: add Byte Queue Limits (BQL)
 support
Message-ID: <20261220064240.021e1ba5@kernel.org>
In-Reply-To: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 17:41:09 +0100 Simon Schippers wrote:
> This series adds BQL (Byte Queue Limits) to the veth driver, reducing
> latency by dynamically limiting in-flight packets in the ptr_ring and
> moving buffering into the qdisc where AQM algorithms can act on it.

Does not apply cleanly any more.
Please note that net-next is closed until after the upcoming merge
window
-- 
pw-bot: cr
