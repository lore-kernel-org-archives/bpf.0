Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021085;
	b=5stdt0H+Xo67aNxLLwxDXX1EEU+Ptk3HkG6WAGwdrbxmvuzbAMdfgffHfrS6WpO/ys2N
	 vlTT2BDk7NypNQOMmhbB7SzRvelx0TWShIjE0Zb5rHOCio2helt2ncFsmlQj4HVqIfltP
	 kfsHbaj4IT3p1e6zIH9+WutAyiL+LsNLPl4OFQdPEHtQs1Ih2SqWlt/xwdR7OZ2CWbSeZ
	 19AcWll1rUzSQ/X82OG1gee7hxBjdFLwI0E1V4HujyBgqfvxRvF6mOe7atoekt4m4+d6w
	 3TrMvDIRYqggHz5QRWFwdOt/bMRF6b07HVHmqW+mzDumBeLypxhICarTFlcDvch27Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=swYgSZUBnWxgd9ybaJEgKIY73IvlgEyU9Xuwwub3tPY=;
	b=vHmtL1zTrOhYVdCgspPDh6L/iMd0EJ0jNeT7rxNnjqnUha9WX2BWydPfGII8NZFtzblA
	 a1i5PEQNVPtF9Df0ytZPbay+oa853waGr+MypQUQcAHB6DUsA5w4YYQpsV3XTE1NDTBb7
	 pYuokBsb6Olao7geUZR6q3ux3jeiDVDTaRNmgu4Tm2EaHee0wswK8+95vFJBrfnQOBIzG
	 kbXgCA+b+4XS9199xgwWr0MuktCS4CTwU81BNnJcxIokuzhQSOeX99Yzvk+/V7UXlQfLb
	 hodzL7Ra54+FSTUF/bBzYVpCmtBR3GwFOphVTfuwtQ2mLl0vWzsUNHrHCIYWI5QEFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4ODxQA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0445606A32F
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4ODxQA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86331F01566;
	Fri, 11 Dec 2026 20:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021084;
	bh=swYgSZUBnWxgd9ybaJEgKIY73IvlgEyU9Xuwwub3tPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i4ODxQA+Eix/ULbDdijUXvg+qgl58vfZuWTqk4AFrCBJlONTJsB4Me5GbC8MaIB/Z
	 JgI+EaQK2NNcHM4jpEHN73JUqnhJehqyH9V6FFKYnLBvX82wQlz3zBnRfQyviCGRKx
	 NNAishQiFEfGrgOZX30NA4Rt/F82/U9wMqQKqs0XbJWNl8WXKjhkDXwm5N9dp1xD9V
	 20MlcNgXhygt4QR0nqlWJZ/kV4zQlC5OMw4WoQECmls37JPETIQxphMi/fhKvnVW9r
	 7+YM4Q/JRigF3Ug3eKU7kEh+p4UEOyMvRxUdBYzCkWpdXViXXuW5IrhJMSMTF+X4dr
	 LQAvOJaDra9jw==
Message-ID: <sashiko-outbox-264533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 05/13] selftests: net: add test for XDP
 headroom on a veth or netkit peer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Gao" <tianyi@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <6a36b2b324244c0bd03e2a2a0aa9c4728dc4f9bb.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
 <6a36b2b324244c0bd03e2a2a0aa9c4728dc4f9bb.1796916434.git.tianyi@cloudflare.com>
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
Date: Fri, 11 Dec 2026 20:31:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: net: main() mounts bpffs before ksft_run() CLI and
  TAP setup
- [Low] selftests: net: missing bpftool and tcx skip checks in
  _load_progs()
--

commit a9aa6ad6a2a182c3b5a8fff26eaaf850b4dd5f27
Author: Tianyi Gao <tianyi@cloudflare.com>

selftests: net: add test for XDP headroom on a veth or netkit peer

This commit adds a kselftest verifying that attaching XDP to one end of a
veth or netkit pair sets xdp_headroom on the peer so generic XDP does not
copy locally generated skbs.

> diff --git a/tools/testing/selftests/net/tx_extra_headroom.py b/tools/tes=
ting/selftests/net/tx_extra_headroom.py
> new file mode 100755
> index 0000000000000..b8e7304bf9332
> --- /dev/null
> +++ b/tools/testing/selftests/net/tx_extra_headroom.py

[ ... ]

> +def _load_progs():
> +    """Load the programs of BPF_OBJ, return the id of their .bss map."""
> +    cmd(f"rm -rf {PIN_DIR}", shell=3DTrue, fail=3DFalse)
> +    bpftool(f"prog loadall {BPF_OBJ} {PIN_DIR}")
> +    defer(cmd, f"rm -rf {PIN_DIR}", shell=3DTrue, fail=3DFalse)
> +    prog_id =3D bpftool(f"prog show pinned {PIN_DIR}/record", json=3DTru=
e)["id"]
> +    return next(map_id for name, map_id in bpf_prog_map_ids(prog_id).ite=
ms()
> +                if name.endswith(".bss"))
> +
> +
> +def _attach_tcx(dev, direction, prog):
> +    """Attach program prog to tcx ingress or egress of dev."""
> +    bpftool(f"net attach tcx_{direction} pinned {PIN_DIR}/{prog} dev {de=
v}")

[Severity: Low]
Should _load_progs() and _attach_tcx() skip with KsftSkipEx when bpftool is
missing or lacks tcx_ingress/tcx_egress support?

tools/testing/selftests/net/Makefile treats bpftool as optional while still
installing tx_extra_headroom.py, so running without bpftool or with an older
build raises FileNotFoundError or CmdExitFailure and fails every subtest
instead of skipping.

[ ... ]

> +def main() -> None:
> +    """Run all test cases."""
> +    if "/sys/fs/bpf type bpf" not in cmd("mount").stdout:
> +        cmd("mount -t bpf bpffs /sys/fs/bpf")
> +    ksft_run([test_peer_xdp,
> +              test_peer_xdp_cloned,
> +              test_peer_xdp_netkit,
> +              test_detach,
> +              test_bond,
> +              test_bridge_vxlan])
> +    ksft_exit()

[Severity: Low]
Can main() defer mounting bpffs until after ksft_run() parses arguments?

Because ksft_run() handles -h and -l, running tx_extra_headroom.py -l when
/sys/fs/bpf is not mounted either performs an unexpected mount or aborts
with CmdExitFailure before listing tests.  If mounting bpffs fails, the
unhandled error also aborts outside kselftest output instead of skipping.

Moving the mount check into _load_progs() and raising KsftSkipEx on failure
would keep -h and -l side-effect free and report missing bpffs as a skip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796916434.gi=
t.tianyi@cloudflare.com?part=3D5
