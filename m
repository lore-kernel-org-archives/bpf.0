Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855384;
	b=cPrdtLCIdw9Jx//aTWf12vp3d/9gLMITs8stYDlwN7Wa9C1qxclSJIk25x58DUNm/Dat
	 sQ7eBX+lJe4tHB4Blio8ugi4sE570VerOzCsVuadTm9BzrcbELv1sbi8mI9EH3vu9IZn/
	 avsvWTeoiz2wAAIIkkTsxXLRmi08JWjZItq5gINXAFmpWSzyJGZV3UJ+BpB1/Pva68hOE
	 h3nxps+7RNAw3jYHq5H0icpNeMrUkDGgh1+7/q6Gl/KKFIsxaJ6isNdQyjkXkounKnfAT
	 /K4TXGQMM51oWFS2PPEfmPKHWHB0xqeC8CXKr06mBgSiHLGdUDqZpIeYw4P3KxVhC9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3DfJrUDe/j2MPNTwThjI3Qt1Vw/7yr1UlpTN37j/h34=;
	b=GOPDKfyqTxkyuu3KhaMpPQqQEu1FI+E+tr5dXKeW1GyhaWl59OvL5S7P9rolth+M1t6A
	 aU0DO5MqgUqoHj2lyg46ZDPYK9L4nJjS8aLcLRv9wKI3orueomAMjfOZIHZ9/ZC03+SgM
	 7M6FnRgPESmtf21quFXhY/E7zcpcUQD+p0sEr6nOEhIXc7fOuxpzVI+siFPiugulZJZdX
	 uJFhneaohsZkc0xT74keRGiaU4JmrNb9pJ8UMSaL7obHL74/96bP//+Zb7lIu347BWtmB
	 n9rgAnGmpVdeoBIlp18k+KBb29DKRCuMIbMzwC8doN7J3m1WTlNODo9t1A+qwdtJWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/csdjWh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5A3606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 02:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/csdjWh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1975F1F000C4;
	Sat,  2 Jan 2027 02:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855384;
	bh=3DfJrUDe/j2MPNTwThjI3Qt1Vw/7yr1UlpTN37j/h34=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Q/csdjWhz3DsMR1bxyfvLjfU//YHvWZ5g4UNjiLWHujpylSp4xcsuuLDMuCCe4qlx
	 1hAAwAsA/0kk+qZRFe2tgsR72ZhKPYUAM9p/EmzOIW8qIX0k5G2/zMIVXRcetrMXXz
	 ypzKdVe59fjEvVD+hxELELtGHNWaHex72kDWMZaa31MeeA4ZJGXLZ8BZBFR4VSP44W
	 ar8Cjg6FgoQFe5wpridHzFmgQPMZSaI+XSOGKRIJh1exz1REfONSdTboOTLGeyul1V
	 JcQUO4k0lweqChvH8lCjpnOXHQr0hYkwiV/w9BbfhPx88KpzGUTzH4heFZXdyyxdCV
	 VxD4FQesu3WZg==
Message-ID: <sashiko-outbox-295129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 3/3] selftests/bpf: Test retries that remove a
 raised bound
Reply-To: sashiko-reviews@lists.linux.dev
To: "JT Wang" <ewilde1311@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20270102015502.4111122-4-ewilde1311@gmail.com>
References: <20270102015502.4111122-1-ewilde1311@gmail.com>
 <20270102015502.4111122-4-ewilde1311@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 02:03:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: retry_keeps_may_goto() matches pass 0 instead
  of pass 1
--

commit 30539bbb68c3af6658d78e6f2d8ab8a3a7529ec4
Author: JT Wang <skyman-wftw@hotmail.com>

selftests/bpf: Test retries that remove a raised bound

This commit adds BPF selftests covering retry passes that narrow raised
context bounds, including preserving loop trip counts and may_goto guards
across passes and checking context size on a large syscall program.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/=
testing/selftests/bpf/progs/verifier_passes.c
> index bd3c40e8657c3..b89b79a4e77eb 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_passes.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
> @@ -3293,6 +3293,81 @@ __naked void join_raises_ctx_size(void)

[ ... ]

> +/* The same, but no pass can show that the loop ends */
> +SEC("syscall")
> +__description("pessimized: a loop that is not proven to end gets may_got=
o")
> +__success __log_level(2) __msg("has no trip count")
> +__naked void retry_keeps_may_goto(void)

[Severity: Medium]
Does __msg("has no trip count") only match pass 0's log output here?

At BPF_LOG_LEVEL2, restart_log() keeps pass 0's log ahead of pass 1's,
and match_positive_msgs() searches from the start of the buffer.  Since
bpf_flow_needs_guard() logs "has no trip count" in pass 0, this test
passes even if pass 1 never runs or drops may_goto.

Adding __msg("pass 1") before __msg("has no trip count") would verify
that pass 1 also keeps the guard, since bpf_flow_new_pass() resets
loop->this_pass before pass 1 logs it again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102015502.4111=
122-1-ewilde1311@gmail.com?part=3D3
