Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252703;
	b=gC9myCL1TwC0Y3JBGgEdXDfCdeawTCGUc6skC0n6KggJcLt248NxNByEAq0Yg4afGbnX
	 nc4GH2bbWZPvXdQzlkODyBBFClBT7SGACUqne0EBneBHUDB0/Ej6uI6h5p+ZHv7e59BLH
	 x0B3h6ZKqzdHIiBNf/QelvN6xCVzZNyMklH9aFsNo7yupMkzJcjpU8aW51ldiU9GV8+ej
	 y16JFT6QL8rjl0WbH66zSHRE/91HaNV0MN6o0K0Ll90jsDuExPqnn+wP77VKTG/nHCq/J
	 hEm2TkIKoCmPI2UTNDiRq4m4tcvw7llX1eRh532bsW09XDW475DTCHClQMHVRH0p47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=kDN6wxrtLU3wBWg3gkjZj48kV/Ag7+Q/Yn6mKazJu/q9rhg1P1HH1u7r1f2siVtkWaG+
	 d7cQn9AIBslbVIgw8S3q5+BEhBPeDy4FIQsB1TItqmrlliWjnNxZuvJhOF24NfYSAAy9Q
	 KTXu1s6CHGJ7eDSNfQNr6IWVQKOKQtFL1nYFRoEyxJ8SVyD125SeSww5ifoG3W8NQhLU7
	 TEywaVlwWBFNU/X8go+F/BPefgIBdVSWWpbPH+Ri1pBFmKO7WpLFg1kFRI1q+b604sZOj
	 B2Acgd0ApZjNo1mJkRtNgCqZxLT2z/iN06ly4aL+r++lGIjU2jFQFn7d2Q9ZIXr1XzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJyPM1NF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D491606A322;
	Wed,  2 Dec 2026 23:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJyPM1NF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5211F00893;
	Wed,  2 Dec 2026 23:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796252703;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VJyPM1NFxbJwEhOZvKxmpICFF5+2TWlPKIw/8nSFpTQr1GfOa7c5SuQywrkrxMAbH
	 gHGQ/7yI7ub43QQatsJvVGZmYUz8DpMWpX4lKNvOOkYqBltqSTIH6zDnpyT5apd+Nb
	 0v0tUW2o1TsxoTmzvy4Gk+FcYhGFzm0c4Tz2pQbVATrfPHjFM3zGrXwPYSfi+tuS1h
	 PmcKCpH2Ao2ceB76dHBcLFDlHFDIfuVQR0wwK8byxBg2THgeW23jaFWqtwg4QHw/t5
	 ns6M45WOu0fbfLmKkxKlgEma/eLTRhhUwAEInGb5SRDBSHSfFSmNw5iET6iev98ZMp
	 Wi+UPoQAm1rNw==
From: netdev-bot+sinfo@kernel.org
To: Frederick Lawler <fred@cloudflare.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak <michal.kubiak@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, kernel-team@cloudflare.com,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
Date: Wed, 02 Dec 2026 23:05:01 +0000
Message-ID: <179625270161.3305.18367361901357936905@kernel.org>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
