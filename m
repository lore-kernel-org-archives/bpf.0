Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929148;
	b=wx72lDEkooLXZJErVN0DxSqVZGnbrzYGOcs2BY6ZVPZFX3tJqjZ6mLSimXc6qPaywqTj
	 PYdjPwheXcMXVriE6RxWjJPOuMh4k6JMRrxz5rXrblveeG7IQq+0jyHFuHvcIzJ3Xj0rP
	 bJorkcA1sxA6XGqNWEcgvG51FH/tW7byZ/0+KaFrtVncXaVhe7rTrYwivantlV1WF5ePf
	 Tlz8wI0fu4FJ0aiy/uQyziSCGRB1uIIkVNNe/NrSzuAVqvdgBJK3vvTrKPwoY/Kpjx7/q
	 aOPcnkXydoyiB5jIlScL4UR016Up39ALGuTmU0ve4AwQm1fZiOZQpTg44k5o0TuQx4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929148;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SFfUZfuFFkULE2MTSPhbb3zh0WTJzlvExj+V2Ec/3hM=;
	b=DMSX4vyePer1e9bzDnEjBs2RBhn2eC+wJFRl08h308S1sZdJ8abt6Ze00KNzZrbBRUYr
	 GAe+3L++v5O+kE9hB1etej2VI7xcvy5mUqOyXWId1tDVOG+rPyGMsITcEwXalrKl2Y+w+
	 bFANq3NpD0ctvroyjrcLfek/7IaKp/Vl46RHYnpRYGISNlw+rxtEcZBLebVwhOv2nt3kx
	 miOyomv/+GqlHp9CD2amBc0Mwy33D2s+F6e9x+8J3FD5PGzIa3t7TjekwMOWEp0FCb+F7
	 FRJYXpDdMzb9/6Kbb96TEayCCkxQzZfGFpC1JrlyYXiEG4MSqF8SETl4oLseHZTuQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vjqf2UJo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4539606A327;
	Thu, 10 Dec 2026 18:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vjqf2UJo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB4D1F0092B;
	Thu, 10 Dec 2026 18:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929148;
	bh=SFfUZfuFFkULE2MTSPhbb3zh0WTJzlvExj+V2Ec/3hM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vjqf2UJosKm01dikUsiSAft/BwPT5SRqiwkNz3hAGMRQ0g7d1ErVcYkk8w8hU56Gc
	 hvshpTnS18CYffJLfIDydy1ex6A/Hkt8XdW/TPoLLGWnTcjgeTrXhrWtzPDnLZ30X3
	 v9W2+Lpi2/G1CoUowlXcB7VpZmEzM1QpSh2J63kHWfkgndIriqYLuOTOWnujJC+Qx+
	 PwRCbao+inyp+fnMO/AQgHFKplZ0HKAC7QneBpzpL+jaiBCuWKeafa+6kvS0b26IUH
	 dvquYGLbjSS1Jq2fTNq02DEZABsfF+v+eqox61fII70YIR6TaOkcvL3Vgp9+YEb3A3
	 v4fctGkx3FdVw==
Subject: Re: [PATCH net-next v2 06/10] selftests/bpf: Test passing metadata to
 kfree_skb tracepoint
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:59:06 +0000
Message-ID: <179692914661.3148.9305786931673781058@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-6-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-6-2a3082d3420e@cloudflare.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch adds a BPF program, cgrp_meta_write_once()
  (SEC("cgroup_skb/egress")), and its global flag write_once_done to…
- [Low] Several new comments say the test writes and reads an skb
  extension (skb_ext).

--

selftests/bpf: Test passing metadata to kfree_skb tracepoint

This patch adds a cgrp_egress_to_kfree_skb subtest to
test_skb_trace_cross_hook. The subtest tags the skb at cgroup/skb egress
and sends UDP to a closed loopback port so the packet is dropped. A
tp_btf/kfree_skb program then reads the stashed metadata back.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 4d2ae0cb813cf..8669753cf5456 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -1190,6 +1190,90 @@ static void test_skb_trace__tcp_ingress(struct test_xdp_meta *skel, const char *
>  	netns_free(ns);
>  }
>  
> +/*
> + * Test skb_ext survival until skb free: cgroup/skb egress -> kfree_skb.
> + * Send UDP to a closed port. The packet is dropped, triggering kfree_skb.
> + */

[Severity: Low]
This isn't a bug, but is skb_ext the right term here? Nothing in this path
seems to use an skb extension.

The bpf_trace_skb() kfunc in net/core/filter.c only sets a single bit:

	if (skb_shared(skb))
		return -EBUSY;

	skb->traced = 1;

The metadata itself is kept in meta_map, keyed by the skb pointer.
write_meta() stores it there, and tp_kfree_meta_read() looks it up with
bpf_map_lookup_elem(&meta_map, &skb).

The new comments in progs/test_xdp_meta.c use the same wording:

/* Write skb_ext from cgroup/skb egress */
/* Write skb_ext from cgroup/skb egress -- only the first matching packet */
/* Read skb_ext from tp_btf/kfree_skb -- tests survival until skb free */

Could these comments say that the meta_map entry for a traced skb
survives until kfree_skb, instead of referring to skb_ext? Comments from
earlier patches in the series use the same wording, and it is still there
at the tip of the series.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> index dfaa181e1cb67..8fd45bbe54242 100644
> --- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> @@ -848,4 +848,47 @@ int sk_filter_meta_read(struct __sk_buff *ctx)

[ ... ]

> +bool write_once_done;
> +
> +/* Write skb_ext from cgroup/skb egress -- only the first matching packet */
> +SEC("cgroup_skb/egress")
> +int cgrp_meta_write_once(struct __sk_buff *ctx)
> +{
> +	if (write_once_done || !is_test_packet_tc(ctx))
> +		return 1;
> +
> +	write_meta(ctx, &meta_map);
> +	write_once_done = true;
> +
> +	return 1;
> +}

[Severity: Low]
Is cgrp_meta_write_once() meant to be used somewhere?

The new subtest test_cgrp_egress_to_kfree_skb() only attaches
skel->progs.cgrp_meta_write. At the tip of the series, cgrp_meta_write_once
and write_once_done only appear in progs/test_xdp_meta.c. The commit
message does not mention this program either. It is still verified and
loaded on every test_xdp_meta__open_and_load(), but it never runs.

If it is being kept for a later user, note that
reset_skb_trace_test_state() does not clear write_once_done:

	skel->bss->test_pass = false;
	skel->bss->tracked_count = 0;
	skel->bss->write_done = false;

Once one subtest attaches it, write_once_done would stay set. Wouldn't
every later subtest that shares the skeleton then silently skip tagging?

Would it be simpler to drop cgrp_meta_write_once() and write_once_done
from this patch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
