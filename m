Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932236;
	b=4Yus0fo9NncLCdAxP19Oek3CGluoqpjckeF4FWqpvxW5IxGOFERD5+4ymGhvXlNTkWs6
	 HJxuL8WtN71B/D0tmsy8Z4jTTHztq9zvUSmBUaaODWqFL9CXHWpE3AtC0GUd+acohz3l9
	 o6vm2wagMaHT6J+sjUFJ21zqpyJmO1kF4RNlicimkBBhoLhG6PcniuCVbcW7x7XwOLxtj
	 OQ5jymgR90Qgx57gxMW7QYBAvpup7mRVg6Y5adWxHsNrjI3c0DSwwJC5JZOCT6eoIVuym
	 +yu9WrM5Xy1vBct8/8ohsuE0HvhHAGc5PHCZISeD/HtFp6wKBsVXUNSY0A5zl1hB7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=ae7J/VLtoHeWy/QZ31chTPyAXhR9TE9r8x7L2YeQXV+itssu7Y+f3Nb2oPj1/cE/rJ9i
	 V284iFvIVxLLy0gyYWYzpphJLT9fvk7MIKhD/pvETJ3rfdqBoEp6WXUgSlBG6eeMmy5bE
	 Qka6f4zm1NpiDqZFdU/O4T+U9v6s1Au6HuJAOTbV6l+4hXnh3H0kctE3ewX0JljAi6hd7
	 tb15kJ1cKxkKbEfKHn+zkNsjMHeLl7mvP+esLeYP1gEJHyKGYE+hrx3oWzdQhg2GXItWq
	 3HouPoK9F0BCr2AXS92LJ7SaqNCGM/+evOvFvkISZGqjumhEoIn8FFR0cF0IVOPGJbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs0X30FC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB08606A31C;
	Sun, 29 Nov 2026 06:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs0X30FC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EDF81F00896;
	Sun, 29 Nov 2026 06:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795932236;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gs0X30FCutd/4CQKhTqcW5UjCydXsaAMB5DTc2VZnXvAyhNWgrvhbExZmap0iffSw
	 HWvlS0VW3/dHH4mAapHpNnijDEykpZ63A+stMR5JbXAieJQo9FQh22Ggq/gPikMNoV
	 8o9EvfyrXMmvFHTH+GIUgvKempkZUl+bMJJGNGyncnOJPeKOmieX7T37XzDxX5yq9u
	 oawSexCSE3lBe/lTMzVg5dQCxeSjZxqYEv76VqStS8aXjauh1ij/J9TM+Jsz9K9jW6
	 xgGb+JefSn9uEvTZSZrVvsMKKiKaPI35+FD3yAx/wMTLm2LwnoWGbUPWKm8r2pWSac
	 XGdUpZEfrGkZg==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: fix XDP ring leaks on setup failures
Date: Sun, 29 Nov 2026 06:03:54 +0000
Message-ID: <179593223468.3305.16477800614102184859@kernel.org>
In-Reply-To: <20261129055937.273668-1-lee@jaeyeong.cc>
References: <20261129055937.273668-1-lee@jaeyeong.cc>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
