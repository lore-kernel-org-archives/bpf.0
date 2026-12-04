Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366660;
	b=k0kWvLGsRg13vGy9Nu2QQ8EiH1BQ9XasKJq2Gjz5T8SQxYJ1BJ3YRD1ONXliiuPfpkZB
	 ON88hfTA5mQeS7OW9hmgE5YGyFUnRpoSOfjhrINqA73vHH3WjKrAim5XfvQqOzwQXFy6m
	 W4TbJdNJjrfH+AjFnyPbJhBbG79U6tZpAWM6WzQ1xn5dnMvqvCzcRnt4Y02NVjdNRIGai
	 8Jvq5m84MIQJ3c83751weCmLW9aUrlPYb6ErmSiG/3MpoUKqoPaJR+AZf1r/il1BuPIUU
	 pcHGL0sWLndg7zEe8ks1k4s+e+qJfiabR+hXtWdodhwy7IxN5Iq5RAk7yqpw9b3k+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366660;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WoJfU0BH6oN4r4KEMH+Mb51M/OvhtmXe7v6HNfNe6PM=;
	b=3/ONjU9aE2+5clYyWHq8zjS6ZWJ/vzgTqwUVHGvxbmxQhNTslEJUwIw32QBT65au/1Xc
	 2RToLw6D4yfBQYoQDq49s1JVWVfrha21xBPGw6hPrZbADgCeVrD2NwxOgPH7K+VVLvVjj
	 Q+C+UKapNUc3SGQAOTvcoHvgq+es51JPYLfIDHrO6um3/ynCEYeAehJhV4sE/jTfyA9sS
	 KqvhtRjejL052zuDdlWP78fF4P+bcRvqRvgod7ZRDDMaJYCRqZhUVfXhxp5XJe1N9BRW1
	 kP/l41++5jSd4un8qfteQMagmnVXMakEcn98Zqxl29+3T/vefZILHy1y0LAmNrJckZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=W4hJWDnj;
	arc=none smtp.remote-ip=185.70.43.99
Received: from mail-4399.protonmail.ch (mail-4399.protonmail.ch [185.70.43.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7000B606A322;
	Fri,  4 Dec 2026 06:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7000B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=W4hJWDnj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796366656; x=1796625856;
	bh=WoJfU0BH6oN4r4KEMH+Mb51M/OvhtmXe7v6HNfNe6PM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=W4hJWDnj67AoV8/EAgL1Z1DQmviMKrlVmWlfr0CqR/bqWe90k+LatQwhq8bR26oEf
	 7ynlixz6MgZqXym4xwpNU7nqhI3DnvRjneWkSMHkiJW3jeRmFntV/F/rzsm8TULKpC
	 lVtQ7Q1xnC/yNY4zUYcAWOIH1YvMGRl4jHzsAlJgMjpRFp02ZaWIxzwVkjPKmcKwnF
	 gX8Vs+mwyl7qERYVBmj9k5MdjbI1PKLpK238s8RDnSayVZxhz9WJLKnj/vVLZbV46a
	 y0x0dOxT0EyzglYBMskwCLQ8SMyklhgqdNwpM+rVxVIUtMaNEmQhysJHhHojFDxlGz
	 +P+AgKrvG4xWQ==
Date: Fri, 04 Dec 2026 06:44:11 +0000
To: netdev@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, martin.lau@kernel.org, kuifeng@meta.com, Paul Moses <p@1g4.org>, Alexei Starovoitov <ast@kernel.org>, stable@vger.kernel.org
Subject: [PATCH net v2] tcp: Skip congestion control updates for the same instance
Message-ID: <20261204064347.1236840-1-p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: fb6becf36b745345bee81921a57317d925947642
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

bpf_struct_ops_map_link_update() invokes the subsystem update callback
even when the link already uses the new map. For TCP congestion control,
tcp_update_congestion_control() then adds and removes the same list
entry, which can corrupt tcp_cong_list.

Return success without changing the list when the old and new
congestion control ops are identical.

Fixes: 8fb1a76a0f35 ("net: Update an existing TCP congestion control algori=
thm.")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
v2: Handle identical ops in tcp_update_congestion_control() instead of
    skipping the update callback in generic BPF struct_ops code. (Alexei)

v1: https://lore.kernel.org/r/20261202053703.938201-1-p@1g4.org
---
CAP_BPF/CAP_PERFMON required.
---
list_del corruption, ffff000001e82a78->prev is LIST_POISON2 (dead0000000001=
22)
WARNING: lib/list_debug.c:61 at __list_del_entry_valid_or_report+0x100/0x15=
4, CPU#1: fun2/47
CPU: 1 UID: 1000 PID: 47 Comm: fun2 Not tainted 7.4.0-rc4 #1 PREEMPT=20
Hardware name: linux,dummy-virt (DT)
pstate: 60400005 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
pc : __list_del_entry_valid_or_report+0x100/0x154
lr : __list_del_entry_valid_or_report+0xfc/0x154
sp : ffff800080ef3cf0
x29: ffff800080ef3cf0 x28: ffff0000011e6200 x27: 0000000000000000
x26: 0000000000000000 x25: 0000000000000000 x24: 0000000000000000
x23: 00000000020a0001 x22: dead000000000122 x21: dead000000000122
x20: ffff800080c158c0 x19: ffff000001e82a78 x18: 0000000000000000
x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
x14: 000000000000009c x13: 0000000000000003 x12: ffff80003ee6e000
x11: ffff0000bf9cc508 x10: 0000000000000001 x9 : ffff800080b86cd0
x8 : 0000000100000001 x7 : 505f5453494c2073 x6 : 0000000000000029
x5 : ffff800080c3bd8f x4 : 0000000000000000 x3 : ffff800080ef3988
x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000000
Call trace:
 __list_del_entry_valid_or_report+0x100/0x154 (P)
 tcp_unregister_congestion_control+0x24/0x5c
 bpf_tcp_ca_unreg+0xc/0x14
 bpf_struct_ops_map_link_dealloc+0x30/0x4c
 bpf_link_dealloc+0x34/0x40
 bpf_link_free+0xb0/0xbc
 bpf_link_put_direct+0x20/0x4c
 bpf_link_release+0x10/0x1c
 __fput+0x50/0x1cc
 fput_close_sync+0x38/0xec
 __arm64_sys_close+0x34/0x70
 do_el0_svc+0x88/0xcc
 el0_svc+0x20/0x54
 el0t_64_sync_handler+0x40/0xfc
 el0t_64_sync+0x154/0x158
=20
 ...
=20
Unable to handle kernel NULL pointer dereference at virtual address 0000000=
000000000
Mem abort info:
  ESR =3D 0x0000000086000006
  EC =3D 0x21: IABT (current EL), IL =3D 32 bits
  SET =3D 0, FnV =3D 0
  EA =3D 0, S1PTW =3D 0
  FSC =3D 0x06: level 2 translation fault
user pgtable: 4k pages, 48-bit VAs, pgdp=3D00000000412cf000
[0000000000000000] pgd=3D0800000041ec8403, p4d=3D0800000041ec8403, pud=3D08=
00000041ec9403, pmd=3D0000000000000000
Internal error: Oops: 0000000086000006 [#1]  SMP
CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G        W           7.4.0-rc=
4 #1 PREEMPT=20
Tainted: [W]=3DWARN
Hardware name: linux,dummy-virt (DT)
pstate: 20400005 (nzCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
pc : 0x0
lr : tcp_enter_loss+0x16c/0x2dc
sp : ffff800080cc3dc0
x29: ffff800080cc3dc0 x28: ffff800080cc3eb8 x27: 0000000000000000
x26: dead000000000122 x25: 000000000000001b x24: 0000000000000000
x23: ffff0000012981c0 x22: ffff800080c95b00 x21: 0000000000000060
x20: 0000000000000000 x19: ffff000001efd340 x18: 000000008cf6d33d
x17: 000000009de3d1c8 x16: 0000000037b1d58d x15: 000000001f98cc76
x14: 00000000fd3a0fac x13: 00000000b211991d x12: 00000000c73d125d
x11: 000000009518c73b x10: 0000000000000007 x9 : ffff000001e82a00
x8 : 0000000000000000 x7 : 00000000e1575f02 x6 : 00000000bde17e00
x5 : 000000000d8e05e2 x4 : 0000000077937876 x3 : 0000000037f0c725
x2 : 00000000863de794 x1 : ffff0000012981f0 x0 : ffff000001efd340
Call trace:
 0x0 (P)
 tcp_retransmit_timer+0x600/0x860
 tcp_write_timer_handler+0xf4/0x1e0
 tcp_write_timer+0x78/0x130
 call_timer_fn+0x20/0x80
 run_timer_softirq+0x290/0x2f4
 handle_softirqs+0x10c/0x250
 __do_softirq+0x10/0x18
 ____do_softirq+0xc/0x14
 call_on_irq_stack+0x30/0x4c
 do_softirq_own_stack+0x18/0x20
 irq_exit_rcu+0x40/0xc0
 el1_interrupt+0x3c/0x58
 el1h_64_irq_handler+0x14/0x1c
 el1h_64_irq+0x78/0x7c
 default_idle_call+0x20/0x28 (P)
 do_idle+0x5c/0xb4
 cpu_startup_entry+0x30/0x34
 secondary_start_kernel+0x128/0x148
 __secondary_switched+0x74/0x78
---
 net/ipv4/tcp_cong.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index 0f99405a78b1..8249cf49c1f8 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -148,6 +148,9 @@ int tcp_update_congestion_control(struct tcp_congestion=
_ops *ca, struct tcp_cong
 =09struct tcp_congestion_ops *existing;
 =09int ret =3D 0;
=20
+=09if (ca =3D=3D old_ca)
+=09=09return 0;
+
 =09ca->key =3D jhash(ca->name, sizeof(ca->name), strlen(ca->name));
=20
 =09spin_lock(&tcp_cong_list_lock);
--=20
2.56.0.lol.gf7de81456940

