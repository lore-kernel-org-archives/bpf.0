Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734704;
	b=J9HVwJE/V+5ds5eNgSnggCi3TogyLAyjZVd/ugj7cwvY50VSqSLZS1VYB+bnKnXUNCCN
	 +oQM7RFuKyVFinh/Tg983LsRrTrg1qjfMNBxF9pZ6Y3HoHzhcxZtp4wbZr1PYWsqm0QOu
	 Et6hhO4WGCeLymZlDGv4MzVZhdQgF2rsaWDu5hPONqoFW8lRGLV6aKmgpDTtmmMOovCSf
	 mri9rXd2UA/DHGD7OmmotJQyR5jFFPyHK1+q2eIHouoz7330aAKfdF8X9L94DmYeJEmaJ
	 PtN47GMuys+1HhvY0u3zhm9hLJwPPCvoIGGggzzTv79EL1zhB9Po+l5iupQUAK1xpKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WEbSNlqfcFk6qewqoXE7CmbmOqt/H7x2aJbKiK1wHm4=;
	b=ODPlq/vkrfbhyxTsjZkfiVJMgE9g69siARHQoipz5p+EHs2BQgpnuy1NvghPki9WJlve
	 XKQZXOyXwUpqBUZMX++DAfIZnFOorkdhBSZriNkG5inCr6Q+ZTQpOKc878Eam6FalMLD1
	 n+bQvQZdK+p/OSF3N928Z3+1Gm35NnqiBRD5xdhWEsGZ17k2zo6TfOfsTQXLF1xqu7Za/
	 SvzNX3A2iYign9P+Y+LzXsXV4BEdQiKdkmILol4mksnS14myE5CArP18hHFH+IBnVT/iN
	 QbDEC2nq35I59hLI/NpX1NgJEpinDV4FZVQIdz5oIeGiGNZ0onxcQpqL8oX1kKDAKLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iQd/qcWQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB0C606A680
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQd/qcWQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AAB01F00936;
	Tue,  8 Dec 2026 12:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734703;
	bh=WEbSNlqfcFk6qewqoXE7CmbmOqt/H7x2aJbKiK1wHm4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iQd/qcWQEpWmPZh1peIPE8MDd4mFQ2q8S+dNHe/Hi7y0+Y50AFMpfia0PME1sJy/S
	 Vp/JAcItXln8xKq2jKbbke5vGxzNtJ4loLScn3G1XCB4FZhwJrwA9I3zcvRJxJ+yQJ
	 GiwRODcievRqUcKzb9KPMXNgKYbERrwL6SgweEvFz91QmzO5YJ0bRwsu/2rHCJZ15s
	 dbWazc5+eKSxTSQqiJcidEsnWEvMKSgvIBfAEPWvViMr4zh67UbKCO38PBXoSSGvIz
	 KNwM0ATkZQyxDD2cRT3Dlwmrdc47GuozUiIUaqtIhqPtr6E4qvjPwssRwdmxmK+noD
	 ZQe9MRbE+Oc1A==
Message-ID: <sashiko-outbox-256553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 09/10] selftests/bpf: Test passing metadata
 to seg6local End.BPF hook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakub Sitnicki" <jakub@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-9-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e@cloudflare.com>
 <20261207-bpf-meta-gated-tracepoints-v2-9-2a3082d3420e@cloudflare.com>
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
Date: Tue, 08 Dec 2026 12:58:23 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/bpf: wrong netns in bpf_tc_hook_destroy() of
  seg6local test
- [Low] selftests/bpf: error paths skip close_netns() in
  test_skb_trace__seg6local()
- [Low] selftests/bpf: unguarded close(server_fd) in
  test_skb_trace__seg6local()
- [Low] selftests/bpf: multi-line comment style in
  test_skb_trace__seg6local()
- [Low] selftests/bpf: hand-rolled netns setup in
  test_skb_trace__seg6local()
--

commit 600062a1f8b45b9c97571383f9160569fb27f6b7
Author: Jakub Sitnicki <jakub@cloudflare.com>

selftests/bpf: Test passing metadata to seg6local End.BPF hook

This commit adds a selftest verifying that stashed skb metadata written at
TC egress can be read back from a seg6local End.BPF hook across a three
network namespace topology.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.=
c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index f722f91aaf20a..90811cbe763ff 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -1456,6 +1456,193 @@ static void test_skb_trace__lwt(struct test_xdp_m=
eta *skel, const char *name,

[ ... ]

> +static void test_skb_trace__seg6local(struct test_xdp_meta *skel)
> +{

[ ... ]

> +	SYS(cleanup_put, "ip netns add seg6_1");
> +	SYS(cleanup_put, "ip netns add seg6_2");
> +	SYS(cleanup_put, "ip netns add seg6_3");

[Severity: Low]
Could this use netns_new() and netns_free() instead of hand-rolling
ip netns add/del and bringing lo up in each namespace?  Other tests in this
file (such as test_skb_trace__veth()) use netns_new(), which also enables
test_progs -m traffic monitoring.

[ ... ]

> +	/* NS2: seg6local End.BPF for fd01::1, then forward to NS3.
> +	 * Use open_netns so the pinned prog on bpffs is accessible.
> +	 */

[Severity: Low]
This isn't a bug, but BPF code uses the multi-line comment style with the
opening /* on its own line (same for the NS3 and NS1 comments below).

[ ... ]

> +	nstoken =3D open_netns("seg6_1");
> +	if (!ASSERT_OK_PTR(nstoken, "open seg6_1"))
> +		goto cleanup_server;
> +
> +	tc_hook.ifindex =3D if_nametoindex("veth1");
> +	if (!ASSERT_GT(tc_hook.ifindex, 0, "ifindex veth1"))
> +		goto cleanup_nstoken;
> +
> +	ret =3D bpf_tc_hook_create(&tc_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
> +		goto cleanup_nstoken;
> +
> +	tc_opts.prog_fd =3D bpf_program__fd(skel->progs.tc_meta_write);
> +	ret =3D bpf_tc_attach(&tc_hook, &tc_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach"))
> +		goto cleanup_tc;
> +
> +	client_fd =3D socket(AF_INET6, SOCK_DGRAM, 0);
> +	if (!ASSERT_GE(client_fd, 0, "socket"))
> +		goto cleanup_tc;

[Severity: Low]
Do these error paths leak nstoken and leave the process in seg6_1?

Jumping to cleanup_tc skips cleanup_nstoken above it, so
close_netns(nstoken) is never called when bpf_tc_attach() or socket()
fails.  That leaks struct nstoken and its orig_netns_fd and leaves
subsequent subtests running inside the deleted seg6_1 namespace.

[ ... ]

> +cleanup_nstoken:
> +	close_netns(nstoken);
> +cleanup_client:
> +	if (client_fd >=3D 0)
> +		close(client_fd);
> +cleanup_tc:
> +	bpf_tc_hook_destroy(&tc_hook);

[Severity: Medium]
Does bpf_tc_hook_destroy(&tc_hook) run in the wrong network namespace here?

tc_hook.ifindex was resolved for veth1 inside seg6_1, but by the time
cleanup_tc runs (on the normal path and after cleanup_nstoken),
close_netns() has already returned the process to the host namespace.
Calling bpf_tc_hook_destroy() with BPF_TC_EGRESS sends RTM_DELTFILTER with
prio 0 in the current namespace, which flushes all TC egress filters on
whichever host interface shares that ifindex (commonly eth0 or a parallel
test's interface under test_progs -j).

Deleting seg6_1 already tears down veth1 and its TC hook, so
bpf_tc_hook_destroy() can be dropped or moved inside seg6_1 before
close_netns().

> +cleanup_server:
> +	close(server_fd);

[Severity: Low]
Can cleanup_server call close(-1) on early failures?

Error paths before start_server() succeeds jump to cleanup_nstoken and fall
through to cleanup_server while server_fd is still -1.  Guarding this with
if (server_fd >=3D 0), as done for client_fd above, avoids the bogus close(=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-bpf-meta-g=
ated-tracepoints-v2-0-2a3082d3420e@cloudflare.com?part=3D9
