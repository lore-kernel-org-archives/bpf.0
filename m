Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812138;
	b=M0NCgid6WibqsEa2R/XdJ/FzfHEKEyksGBZvYQrSuTZ77VW/Hy/4vVm3otQsDYkNh+bW
	 n01WJwRXRpM54Nw92SwwPfALcj7WMoQT9/sBOilrRoerifhOHeW2+TsguE5nHmhPNAsKc
	 rFWY3yl6kgiNTgK0MCRadj8OAp4Z6WQBAR2Ufi7mzaehqrc2LG33TlxUuJb/cZTsjV8Ji
	 fKRoMZuNzRjjqqqg40Q9LoHPTMOxTnNhYRPP4jRrI9uwSHFLt0an0cxQeFeWiM4CDRPF1
	 HLFqLPEs3gPyGVxIk39x19BSJipHJnLHzvL9tEmAxjxRQ65vV48NFTPXg1DsjAqUJLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812138;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=JRBkQmWBn60cJOZrEdVwMv2LreU1VemoC1xCSM+hUs8=;
	b=k1EbxmvagrzUJ03IcUCos9eIlVBN5UzjndE4WmpYsOvw/s6Xmct5AIO6TLl/VgW5bL2k
	 fFKCiViHKFdYvr58dT2qWgmWHpNm6tQMl9a7VcF5xGIRQHwmGAVQr8Eajl19eGnebdMia
	 vNNchAZJBansSPHDRvapFdokOncknl0vLMITKjBXIreThXMPgpXlm1IzRgZLXV+6yXy7H
	 A2czSq7h8keaTHVNowzdXeYO9IJ14nKapUfi4WWA47wKTvcOC5KXGcoEOzcXRgwTlR3xC
	 aGRiaYy8Ac+039wH5qF1D1bkG+LEh0dUe2Vx8P4kGAj32e9B6ZxYqEJOi2Lpu9/FQtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=em7E7Lii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451C8606A31D;
	Wed,  9 Dec 2026 10:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=em7E7Lii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887061F0092B;
	Wed,  9 Dec 2026 10:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812138;
	bh=JRBkQmWBn60cJOZrEdVwMv2LreU1VemoC1xCSM+hUs8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=em7E7LiiI1COYb2ZcD1e1qXZ3Hp+cHAt5q6Gwt9YnQNMLXU95BEJVPu441JA/DE8h
	 a8GHQEv25g15P/EyGXThNbAF/uTJPWw19b37uiDhtCgjdvxbIQDzDBXLb2RoLiC3+S
	 7hZgbBpmMEUhyK6hR3OQU6YTx/MhZsi6KLa0Hx97ZfxvUt3t/BA4N31p65ZX+Dg1OS
	 rSpiSLExH0hPIPUPfWvu+SlhCZcqE0Q5yzpd6JcSSRXbHfVlfUw1Z2FitxsLlCcQ4A
	 bZgwwqrhIFNnV8UWlrXfZ2aMyPsMn6q5YmLw1x0RsYcjTPgu64BIPPOzKgAZxv23aQ
	 zutMerdrbtSDg==
Content-Type: multipart/mixed; boundary="===============2406233966518071368=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ca1add41a24cfc38e56d466c9cc31887a306727bfe80607325976ca07eb56a89@mail.kernel.org>
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
From: bot+bpf-ci@kernel.org
To: jiayuan.chen@linux.dev,bpf@vger.kernel.org
Cc: jiayuan.chen@linux.dev,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,willemb@google.com,horms@kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org,jakub@cloudflare.com,rhkrqnwk98@gmail.com,mhal@rbox.co,mattia.meleleo@coralogix.com,kuniyu@google.com,linux-kernel@vger.kernel.org,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 10:28:57 +0000 (UTC)

--===============2406233966518071368==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, sockmap: Disable the stream parser

TL;DR: Nits only: after removing the stream parser tests, leftover dead
selftest code remains (strp parameter, prog_stream_parser/parser_map,
skb_use_parser, txmsg_omit_skb_parser). Could it be dropped too?

> diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> --- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> +++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c

[ ... ]

> @@ -1432,8 +1430,6 @@ void test_sockmap_basic(void)
>  		test_sockmap_zc();
>  	if (test__start_subtest("sockmap recover"))
>  		test_sockmap_copied_seq(false);
> -	if (test__start_subtest("sockmap recover with strp"))
> -		test_sockmap_copied_seq(true);

This isn't a bug, but now that the "sockmap recover with strp" subtest is
gone, test_sockmap_copied_seq() is only called with strp set to false.

Could the strp parameter and the 'if (strp)' block that attaches
prog_skb_verdict_ingress_strp as BPF_SK_SKB_STREAM_PARSER be dropped as
well, or are they meant to stay until the bpf-next removal?

>  	if (test__start_subtest("sockmap tcp multi channels"))
>  		test_sockmap_multi_channels(SOCK_STREAM);

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c b/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c
> --- a/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c
> +++ b/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c

[ ... ]

> @@ -727,24 +727,18 @@ static void test_skb_redir_to_connected(struct test_sockmap_listen *skel,
>  					int sotype)
>  {
>  	int verdict = bpf_program__fd(skel->progs.prog_stream_verdict);
> -	int parser = bpf_program__fd(skel->progs.prog_stream_parser);
>  	int verdict_map = bpf_map__fd(skel->maps.verdict_map);

This isn't a bug, but this removes the last users of
skel->progs.prog_stream_parser and skel->maps.parser_map in
prog_tests/sockmap_listen.c.

Are prog_stream_parser and parser_map in progs/test_sockmap_listen.c still
needed, or could they be removed along with their last users?

[ ... ]

> diff --git a/tools/testing/selftests/bpf/test_sockmap.c b/tools/testing/selftests/bpf/test_sockmap.c
> --- a/tools/testing/selftests/bpf/test_sockmap.c
> +++ b/tools/testing/selftests/bpf/test_sockmap.c
> @@ -950,16 +950,6 @@ static int run_options(struct sockmap_options *options, int cg_fd,  int test)
>  		goto run;
>  
>  	/* Attach programs to sockmap */
> -	if (!txmsg_omit_skb_parser) {
> -		links[0] = bpf_program__attach_sockmap(progs[0], map_fd[0]);
> -		if (!links[0]) {
> -			fprintf(stderr,
> -				"ERROR: bpf_program__attach_sockmap (sockmap %i->%i): (%s)\n",
> -				bpf_program__fd(progs[0]), map_fd[0], strerror(errno));
> -			return -1;
> -		}
> -	}
> -

This isn't a bug, but txmsg_omit_skb_parser is now never read, and its
--txmsg_omit_skb_parser option is still accepted and does nothing.

Similarly, test_txmsg_ingress_parser() and test_txmsg_ingress_parser2() were
the only writers of skb_use_parser and opt->check_recved_len, so the
'if (skb_use_parser)' block in run_options() and the check_recved_len
branches in msg_loop() can no longer execute.

Could skb_use_parser, txmsg_omit_skb_parser (and its option),
check_recved_len and those blocks be dropped along with the parser cases,
or are they intentionally kept until the bpf-next removal?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48277357836
--===============2406233966518071368==--
