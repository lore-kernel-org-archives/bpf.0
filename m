Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966611;
	b=NsfeCu4FJBRvFrJHtKajF0GELXWicGRAiCVRl8Sqkb1Ssm4ksqbWxEtfmMQuLRhS/t5V
	 eCT6aP9Q2ML7HQHU02niT63KyE36HPnNJy1WlT8qeuGibIOsKSqCFW5Gya3YQ8FwCGWa8
	 ufqSF9y1CMxxgHZdG5M41JU1wd0sloRvlMO4XXfKKHHWywN3eEzJDRIDg/TqC+C9Z0hYX
	 7fB/6w1pMtvndKyGwPQ+l25Ul6jlINn2tDhORHheKVg3AUebs2bE9dvQOJQvFMikdNdyr
	 IRNYJ7sgP+Tl/cA0kq5EQ5sCNn7yF5DjJ0eidHiog3GBZFl+W7pqmw/8FUo8LyAKMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966611;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LgFp1pbw7lP4AJ4GCqYzwd+LQF6gfD9DChaFZSWW00k=;
	b=jxepZrNlZLoqBqmEvcMuQNVO+XQ6Dm/MzFoCOZ5c/W0BhAxcNyL3mjXbnyRMWU3NDMzN
	 8ndZaKdnJJi4VGOhNYg/j5ooOuNKbrKOiu0iMYxzgzpEl7OzVMsjwaMAbIx4wLt0zK8zs
	 rqeJUGe1cx05PRB459w+VIyjHDoJvmSZvdKegL0qcCM3hmWHJaTRgKBmDJj62yF2WhKdf
	 Qu+fGO2Fq9E6Hp1/OJN9dRcwIunqSsEziS1BPQY4lxBWqYDOC9pKR23018xVL6F2sF692
	 VuGKqh+WcoiI5T9p8l1gwM9kTdmrXuIYgM4P/USvonWTE50dym5XS8g+XjEc+WJSwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=t4wcyugdubdmhdgmjkzvta6ofu.protonmail2 header.b=k7C1e9Ne;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E881C606A33A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E881C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=t4wcyugdubdmhdgmjkzvta6ofu.protonmail2 header.b=k7C1e9Ne
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=t4wcyugdubdmhdgmjkzvta6ofu.protonmail2; t=1797966607;
	x=1798225807; bh=LgFp1pbw7lP4AJ4GCqYzwd+LQF6gfD9DChaFZSWW00k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=k7C1e9NeCIQjX5NTae6a3kWjrT04E74WzzDguEvnYN1C7yd35IiyLzngDh6LMxpI6
	 hH4Ho4S0+la+0+ArqJ2dlAcn73RU5tg9rLPRBCKQIu1mCq+t3gZArsVn1grL5mOPBI
	 YcaOZ22k6Su1BaqbwTzEjh/ZV1yTajYVsCGsigD0S4l8ToYU0KvhKFwKghsLotTGgc
	 FFq74Z2B27jNKCzwRGODc9GjfS1XJWpiXUX3RAI54UsPXlKwSdDPkSKmt5YUmo4ogR
	 32WYby7yu45uZF0aeP3gd6dD7rgOjeeCOezMeHZAA1RdehpcP3GVwPejL/mUzj5Z2M
	 tPDEG+tyU5bAQ==
Date: Tue, 22 Dec 2026 19:10:00 +0000
To: netdev@vger.kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: bpf@vger.kernel.org, andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me, stefano.salsano@uniroma2.it, hangbin.liu@linux.dev
Subject: [PATCH net v2 2/2] selftests/bpf: test local delivery after End.DT6 decapsulation
Message-ID: <20261222190943.162435-2-leegun25@proton.me>
In-Reply-To: <20261222190943.162435-1-leegun25@proton.me>
References: <20261222190943.162435-1-leegun25@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 7972a746099c7fe5e444e19d13dec3224fee70a9
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Add an End.DT6 subtest alongside the existing forwarding test.
Verify UDP payload delivery in NS5 after End.BPF decapsulation.

Use a VRF local route because seg6_lookup_nexthop() rejects
loopback routes.

Tested in QEMU on net/main (8092f60a2062). The new subtest fails
on the unpatched and v1 kernels and passes after the fix.
The existing forwarding subtest passes on all three kernels.

Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
Changes in v2:
- New patch.

v1: https://lore.kernel.org/netdev/179755031766.264047.2738421551197204319@=
proton.me/

 .../selftests/bpf/prog_tests/lwt_seg6local.c  | 48 ++++++++++++++++---
 .../selftests/bpf/progs/test_lwt_seg6local.c  | 12 +++++
 2 files changed, 53 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c b/tools=
/testing/selftests/bpf/prog_tests/lwt_seg6local.c
index 1b25d5c5f..4b7efb2e3 100644
--- a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
+++ b/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
@@ -22,8 +22,9 @@
  * Each End.BPF action will validate the operations applied on the SRH by =
the
  * previous BPF program in the chain, otherwise the packet is dropped.
  *
- * An UDP datagram is sent from fb00::1 to fb00::6. The test succeeds if t=
his
- * datagram can be read on NS6 when binding to fb00::6.
+ * A UDP datagram is sent from fb00::1 to fb00::6. The forwarding test
+ * receives it in NS6, while end_dt6_local receives it in NS5 via a VRF
+ * local route after End.DT6 decapsulation.
  */
=20
 #include "network_helpers.h"
@@ -111,11 +112,23 @@ static int setup(void)
=20
 #define SERVER_PORT 7330
 #define CLIENT_PORT 2121
-void test_lwt_seg6local(void)
+static int bind_server_vrf(int fd, void *opts)
+{
+=09const char *device =3D opts;
+
+=09return setsockopt(fd, SOL_SOCKET, SO_BINDTODEVICE,
+=09=09=09  device, strlen(device) + 1);
+}
+
+static void run_lwt_seg6local(bool local_dt6)
 {
+=09struct network_helper_opts server_opts =3D {
+=09=09.post_socket_cb =3D bind_server_vrf,
+=09=09.cb_opts =3D "vrf-dt6",
+=09};
 =09struct sockaddr_in6 server_addr =3D {};
 =09const char *ns1 =3D NETNS_BASE "1";
-=09const char *ns6 =3D NETNS_BASE "6";
+=09const char *server_ns =3D local_dt6 ? NETNS_BASE "5" : NETNS_BASE "6";
 =09struct nstoken *nstoken =3D NULL;
 =09const char foobar[] =3D "foobar";
 =09ssize_t bytes;
@@ -125,11 +138,24 @@ void test_lwt_seg6local(void)
 =09if (!ASSERT_OK(setup(), "setup"))
 =09=09goto out;
=20
-=09nstoken =3D open_netns(ns6);
-=09if (!ASSERT_OK_PTR(nstoken, "open ns6"))
+=09if (local_dt6) {
+=09=09SYS(out, "ip -n %s5 link add vrf-dt6 type vrf table 118", NETNS_BASE=
);
+=09=09SYS(out, "ip -n %s5 link set dev vrf-dt6 up", NETNS_BASE);
+=09=09SYS(out, "ip -n %s5 link set dev veth8 master vrf-dt6", NETNS_BASE);
+=09=09SYS(out, "ip -n %s5 -6 addr replace fb00::87/16 dev veth8 scope link=
 nodad",
+=09=09    NETNS_BASE);
+=09=09SYS(out, "ip -n %s5 -6 addr add fb00::6/128 dev vrf-dt6 nodad", NETN=
S_BASE);
+=09=09SYS(out,
+=09=09    "ip -n %s5 -6 route add fd00::3 table 118 encap seg6local action=
 End.BPF endpoint obj %s sec end_dt6 dev veth8",
+=09=09    NETNS_BASE, BPF_FILE);
+=09}
+
+=09nstoken =3D open_netns(server_ns);
+=09if (!ASSERT_OK_PTR(nstoken, "open server ns"))
 =09=09goto out;
=20
-=09sfd =3D start_server_str(AF_INET6, SOCK_DGRAM, "fb00::6", SERVER_PORT, =
NULL);
+=09sfd =3D start_server_str(AF_INET6, SOCK_DGRAM, "fb00::6", SERVER_PORT,
+=09=09=09       local_dt6 ? &server_opts : NULL);
 =09if (!ASSERT_OK_FD(sfd, "start server"))
 =09=09goto close_netns;
=20
@@ -174,3 +200,11 @@ void test_lwt_seg6local(void)
 out:
 =09cleanup();
 }
+
+void test_lwt_seg6local(void)
+{
+=09if (test__start_subtest("forwarding"))
+=09=09run_lwt_seg6local(false);
+=09if (test__start_subtest("end_dt6_local"))
+=09=09run_lwt_seg6local(true);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c b/tools=
/testing/selftests/bpf/progs/test_lwt_seg6local.c
index fed66f36a..c550154e9 100644
--- a/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
+++ b/tools/testing/selftests/bpf/progs/test_lwt_seg6local.c
@@ -425,4 +425,16 @@ int __inspect_t(struct __sk_buff *skb)
 =09return BPF_REDIRECT;
 }
=20
+SEC("end_dt6")
+int __end_dt6(struct __sk_buff *skb)
+{
+=09int table =3D 118;
+
+=09if (bpf_lwt_seg6_action(skb, SEG6_LOCAL_ACTION_END_DT6,
+=09=09=09=09&table, sizeof(table)))
+=09=09return BPF_DROP;
+
+=09return BPF_REDIRECT;
+}
+
 char __license[] SEC("license") =3D "GPL";
--=20
2.56.1

