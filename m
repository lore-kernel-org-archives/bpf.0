Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203602;
	b=N80IIctvXr3lV7jEK2nGJztt17tjaQ3UjMyEK5j0Tey7R6LiPgxDcI74GAfkAfmLJqmC
	 /WUh2UnNvN6qoau/GUzYjUkqpmkxxoB91+l2BZgm430Jcf0jRQh63Eq8mHAOWUY49ZgGI
	 ZTbpT3kQBIYr7xn66aVTSbJ3qAVB4CN/e65VMk1gnhXO+AAx9MnPfXP8P2wU14+YVfno8
	 /p9gZk1lQ747dv2FobwaY7Fm9nDKDk7xLMfzsM21ZEdROJAU+y6WJm61x15FbowifYlJS
	 qoh8J0AaFWOleksjul2piINsc0hMGbQBqJyQhQQ93rXeI9eo4MoLjcdJEujIXKWR8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203602;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=eofrZ75pcGXhCibtKea5hSOdUmzxX5Td3MbaeeOm1cs=;
	b=hUgdlHf9FfvBFXm86RLWJNTByyPv0KsABY1U+f2Yv6wUuv8T6SxOQ46p4n5hIyvn3TGO
	 PMti26MdFwVH0vGRQHeGiUkmXNbP+8mp43pVTgKOfvdkdTpVHT8qw/tHSkER2T/4BwelD
	 xHigo9SPSOyf3owHR2elpk1MenAzsnzxsq/NI/KFR4rgRfgxkcq8WADla34LWHh47Dgf4
	 7AM2p39kQT8IS3wQCkImUhc0jNkKw1jXvPwSee3Jz5IkW46hb6em57Q8DMRDhO7E3XqRR
	 fnnFT8Z00CUA+qbAOpoFBHV/E2zg+wWX4ABxriCylaki/py0sMcE3w7hb5FzlxO9gKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yq3d/K3i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12720606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq3d/K3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2F51F00936;
	Sun, 13 Dec 2026 23:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203601;
	bh=eofrZ75pcGXhCibtKea5hSOdUmzxX5Td3MbaeeOm1cs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Yq3d/K3ionUW07KDPJoMJ5ntCjv4kRdmi32mXHMhz12Kie1YehDWQs8dahfRdriCI
	 wXCyJ+uvXl8olmdmPQHOkjRsl627qRSj8yA+UeGZwSlPyv4eVQdc90GARcbsDqBCn7
	 JQ2Oyb9XmEAY1TG0GCnqNKg0DTPzA1y9VGDZHGRoYkLm2YbYi2K6mPkZ/gsj3tFEL/
	 s6C139QuT+X0fUmCwqlLuEhNDqS4BtU6+TQd+ogaau0sZ3X5fU4Kxek/NRZ4Z6Adix
	 0qZnipxzE6CWVO1G3KBc2lpql9ZwtIt2ILJXh1a9lZPd2adg+q0H8Oj2s/Y2jEGqhE
	 /NXBGoqx4cNzw==
Content-Type: multipart/mixed; boundary="===============3190002096538474372=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <fb9b96a6dc689cc8e87542be99b3dabc52dc30aa526a75da42e60709b8bf566e@mail.kernel.org>
In-Reply-To: <20261213223126.3689016-5-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-5-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 04/22] resolve_btfids: Untag functions whose result is ignored
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:13:20 +0000 (UTC)

--===============3190002096538474372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> resolve_btfids: Untag functions whose result is ignored

TL;DR: Commit message only: the list of functions still attachable by fmod_ret
after untagging may be incomplete, since functions in explicit fmodret BTF ID
sets stay attachable too.

>     resolve_btfids: Untag functions whose result is ignored
>
>     A caller that ignores a result continues as if the call was successful:
>       sctp_outq_init()
>         sctp_sched_set_sched();   <- skipped: the queue has no scheduler
>       sctp_stream_init()
>         sched->unsched_all();     <- NULL dereference
>     [ ... ]
>     An fmod_ret program cannot attach to an untagged function. The exceptions
>     are syscalls, security_*() and ALLOW_ERROR_INJECTION() functions.
>     [ ... ]
>     Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Is this list of exceptions complete?

In bpf_check_attach_target(), BPF_MODIFY_RETURN is also allowed through
btf_kfunc_is_modify_return() before the decl tag is consulted:

    if (btf_kfunc_is_modify_return(btf, btf_id, prog) ||
        !check_attach_modify_return(addr, tname))
            ret = 0;
    if (ret) {
            /* Nobody declared it as a target. Has the build tagged it? */
            tgt_info->fmodret_retvals =
                    btf_find_func_tag_value(btf, btf_id, "bpf_fmodret_retval:");

Functions registered with register_btf_fmodret_id_set(), such as the sets in
net/bpf/test_run.c (bpf_test_modify_return_set) and net/mptcp/bpf.c
(bpf_mptcp_fmodret_set), stay attachable whether or not they are untagged.

Could the commit message also name the explicit fmodret BTF ID sets as an
exception?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49174511310
--===============3190002096538474372==--
